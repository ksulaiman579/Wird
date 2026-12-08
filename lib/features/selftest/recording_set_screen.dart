import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/cloud/cloud_config.dart';
import '../../core/content/quran_repository.dart';
import '../../core/recitation/recitation_align.dart';
import '../../core/recitation/recitation_model.dart';
import '../../core/recitation/wav.dart';

/// TEST BUILD ONLY (route guarded by kTestBuild). Records the recitation
/// evaluation set (brief v4 Stage 2): the tester recites fixed ayahs, once
/// cleanly and optionally once with a deliberate mistake, and notes what
/// the mistake was. Each take is kept as a WAV plus a JSON line with what
/// the on-device model heard and how the app judged it.
///
/// How the files reach the developer (docs/testing/RECORDINGS.md):
///  1. USB: files live in the app's external folder, so `adb pull` works
///     without root (tool/pull_recordings.sh).
///  2. Share: sends all files through the Android share sheet.
///  3. Upload: to the Supabase bucket `recitation-eval` (one-time SQL).
class RecordingSetScreen extends ConsumerStatefulWidget {
  const RecordingSetScreen({super.key});

  @override
  ConsumerState<RecordingSetScreen> createState() => _RecordingSetScreenState();
}

/// The fixed set: short ayahs most testers know, so mistakes are deliberate.
const evalAyahs = <(int, int)>[
  (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7),
  (112, 1), (112, 2), (112, 3), (112, 4),
  (113, 1), (113, 2), (114, 1), (114, 2),
  (103, 1), (103, 2), (103, 3), (108, 1), (108, 2),
];

class _RecordingSetScreenState extends ConsumerState<RecordingSetScreen> {
  final _rec = AudioRecorder();
  final _pcm = BytesBuilder();
  final _note = TextEditingController();
  final _who = TextEditingController();
  StreamSubscription<Uint8List>? _sub;
  int _i = 0;
  String _arabic = '';
  bool _recording = false;
  bool _mistake = false;
  String _status = '';
  bool? _modelReady;
  double? _modelProgress;
  Directory? _dir;

  @override
  void initState() {
    super.initState();
    _load();
    RecitationModel.isInstalled().then((v) {
      if (mounted) setState(() => _modelReady = v);
    });
  }

  Future<void> _downloadModel() async {
    setState(() => _modelProgress = 0);
    final ok = await RecitationModel.download(
      onProgress: (p) {
        if (mounted) setState(() => _modelProgress = p);
      },
    );
    if (mounted) {
      setState(() {
        _modelProgress = null;
        _modelReady = ok;
        if (!ok) _status = 'Model download failed. Check the connection and try again.';
      });
    }
  }

  /// Loudest sample as a share of full scale (16-bit PCM).
  static double _peak(Uint8List pcm) {
    final d = ByteData.sublistView(pcm);
    var m = 0;
    for (var i = 0; i + 1 < pcm.length; i += 2) {
      final v = d.getInt16(i, Endian.little).abs();
      if (v > m) m = v;
    }
    return m / 32768;
  }

  Future<Directory> _folder() async {
    final base = await getExternalStorageDirectory() ?? await getApplicationDocumentsDirectory();
    return Directory('${base.path}/recordings')..createSync(recursive: true);
  }

  Future<void> _load() async {
    _dir ??= await _folder();
    final index = _i;
    final (s, a) = evalAyahs[index];
    final surah = await ref.read(quranRepositoryProvider).loadSurah(s);
    // A quicker tap may have moved on already: don't show a stale ayah.
    if (!mounted || index != _i) return;
    setState(() => _arabic = surah.ayahs.firstWhere((x) => x.ayah == a).arabic);
  }

  List<File> get _files => _dir == null
      ? const []
      : (_dir!.listSync().whereType<File>().toList()..sort((a, b) => a.path.compareTo(b.path)));

  Future<void> _start() async {
    if (!await _rec.hasPermission()) {
      setState(() => _status = 'Microphone permission refused.');
      return;
    }
    _pcm.clear();
    final stream = await _rec.startStream(const RecordConfig(
      encoder: AudioEncoder.pcm16bits, sampleRate: 16000, numChannels: 1));
    _sub = stream.listen(_pcm.add);
    setState(() { _recording = true; _status = 'Recording… tap Stop when done.'; });
  }

  Future<void> _stop() async {
    await _rec.stop();
    await _sub?.cancel();
    setState(() { _recording = false; _status = 'Saving…'; });
    final (s, a) = evalAyahs[_i];
    final stamp = DateTime.now().toUtc().toIso8601String().replaceAll(RegExp(r'[:.]'), '-');
    final name = '${s.toString().padLeft(3, '0')}_${a.toString().padLeft(3, '0')}_${_mistake ? 'mistake' : 'clean'}_$stamp';
    final wav = File('${_dir!.path}/$name.wav');
    await wav.writeAsBytes(wavBytes(_pcm.toBytes()), flush: true);
    String? heard;
    List<Map<String, Object?>>? judged;
    // Silence makes the model invent words; don't record a judgement for it.
    if (_peak(_pcm.toBytes()) >= 0.01 && await RecitationModel.isInstalled()) {
      try {
        heard = await RecitationModel.transcribe(wav.path);
        judged = [
          for (final w in alignRecitation(_arabic, heard))
            {'word': w.verified, 'heard': w.heard, 'kind': w.kind.name, 'confidence': w.confidence.name},
        ];
      } catch (e) {
        heard = 'ERROR $e';
      }
    }
    final info = await PackageInfo.fromPlatform();
    final meta = {
      'file': '$name.wav',
      'surah': s, 'ayah': a, 'text': _arabic,
      'take': _mistake ? 'mistake' : 'clean',
      'mistake_note': _mistake ? _note.text.trim() : '',
      'reciter': _who.text.trim(),
      'seconds': _pcm.length / 32000,
      'model_heard': heard,
      'app_judgement': judged,
      'app': '${info.version}+${info.buildNumber}',
      'device': Platform.operatingSystemVersion,
    };
    await File('${_dir!.path}/$name.json').writeAsString(jsonEncode(meta));
    _note.clear();
    final peak = _peak(_pcm.toBytes());
    setState(() => _status = peak < 0.01
        ? 'Saved $name, but it is SILENT (peak ${(peak * 100).toStringAsFixed(2)}%). Check the microphone.'
        : 'Saved $name (peak ${(peak * 100).round()}%)'
            '${heard == null ? '. Model not run.' : ''}');
  }

  Future<void> _share() async {
    final f = _files;
    if (f.isEmpty) return;
    await SharePlus.instance.share(ShareParams(files: [for (final x in f) XFile(x.path)], text: 'Wird recitation set'));
  }

  Future<void> _upload() async {
    final f = _files;
    var ok = 0;
    setState(() => _status = 'Uploading ${f.length} files…');
    for (final x in f) {
      final name = x.uri.pathSegments.last;
      try {
        final r = await http.post(
          Uri.parse('${CloudConfig.supabaseUrl}/storage/v1/object/recitation-eval/$name'),
          headers: {
            'apikey': CloudConfig.supabasePublishableKey,
            'Authorization': 'Bearer ${CloudConfig.supabasePublishableKey}',
            'Content-Type': name.endsWith('.wav') ? 'audio/wav' : 'application/json',
            'x-upsert': 'false',
          },
          body: await x.readAsBytes(),
        );
        if (r.statusCode < 300 || r.statusCode == 409) ok++;
      } catch (_) {}
    }
    if (mounted) setState(() => _status = 'Uploaded $ok of ${f.length}. (409 = already there.)');
  }

  @override
  void dispose() {
    _sub?.cancel();
    _rec.dispose();
    _note.dispose();
    _who.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (s, a) = evalAyahs[_i];
    final takes = _files.where((f) => f.path.endsWith('.wav')).length;
    return Scaffold(
      appBar: AppBar(title: const Text('Record test set')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Recite each ayah once correctly. If you can, record it a second time with one '
            'mistake on purpose (skip a word, wrong vowel, say a word twice) and write what you did.'),
        const SizedBox(height: 8),
        TextField(controller: _who, decoration: const InputDecoration(
            labelText: 'Reciter (e.g. "Waleed, adult male"; no full names needed)', border: OutlineInputBorder())),
        const SizedBox(height: 8),
        if (_modelReady == false)
          _modelProgress == null
              ? OutlinedButton.icon(
                  onPressed: _downloadModel,
                  icon: const Icon(Icons.download),
                  label: const Text('Download recitation model (78 MB) first'),
                )
              : LinearProgressIndicator(value: _modelProgress),
        if (_modelReady == true) const Text('Recitation model ready.'),
        const SizedBox(height: 16),
        Row(children: [
          IconButton(onPressed: _recording || _i == 0 ? null : () { setState(() => _i--); _load(); }, icon: const Icon(Icons.chevron_left)),
          Expanded(child: Text('Ayah ${_i + 1} of ${evalAyahs.length}  ($s:$a)', textAlign: TextAlign.center)),
          IconButton(onPressed: _recording || _i == evalAyahs.length - 1 ? null : () { setState(() => _i++); _load(); }, icon: const Icon(Icons.chevron_right)),
        ]),
        Card(child: Padding(padding: const EdgeInsets.all(16),
            child: Text(_arabic, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 26, height: 1.8)))),
        SwitchListTile(
          title: const Text('This take has a deliberate mistake'),
          value: _mistake,
          onChanged: _recording ? null : (v) => setState(() => _mistake = v),
        ),
        if (_mistake)
          TextField(controller: _note, decoration: const InputDecoration(
              labelText: 'What mistake? (e.g. skipped word 3)', border: OutlineInputBorder())),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _recording ? _stop : _start,
          icon: Icon(_recording ? Icons.stop : Icons.mic),
          label: Text(_recording ? 'Stop and save' : 'Record'),
        ),
        const SizedBox(height: 8),
        Text(_status),
        const Divider(height: 32),
        Text('$takes takes saved on this phone.'),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          OutlinedButton.icon(onPressed: takes == 0 ? null : _share, icon: const Icon(Icons.share), label: const Text('Share all')),
          OutlinedButton.icon(onPressed: takes == 0 ? null : _upload, icon: const Icon(Icons.cloud_upload), label: const Text('Upload all')),
        ]),
        const SizedBox(height: 8),
        const Text('Or plug the phone into the PC with USB debugging on; the files can be copied straight off.',
            style: TextStyle(fontSize: 12)),
      ]),
    );
  }
}
