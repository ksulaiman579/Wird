import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/recitation/recitation_align.dart';
import '../../core/recitation/recitation_model.dart';
import '../../core/recitation/live_reveal.dart';
import '../../core/recitation/speech_endpoint.dart';
import '../../core/haptics.dart';
import '../../core/recitation/wav.dart';
import '../../core/theme/app_theme.dart' show quranTextStyle;

/// What the sheet reports back when an attempt is scored.
typedef RecitationResultCallback = void Function(RecitationSummary summary);

/// Recitation tutor (beta). One tap opens it and listening starts at once;
/// words appear as they are recited; a pause longer than the chosen grace
/// period ends the attempt by itself. Audio stays on the phone and is
/// deleted after scoring.
Future<void> showRecitationCheck(
  BuildContext context,
  String verified, {
  VoidCallback? onHearCorrect,
  RecitationResultCallback? onResult,
}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _RecitationSheet(
        verified: verified,
        onHearCorrect: onHearCorrect,
        onResult: onResult,
      ),
    );

enum _Stage { checking, needsModel, downloading, listening, working, result, error }

const _graceKey = 'recitation_grace_ms';
const _graceChoices = [1500, 2500, 4000];

class _RecitationSheet extends StatefulWidget {
  const _RecitationSheet({required this.verified, this.onHearCorrect, this.onResult});
  final String verified;
  final VoidCallback? onHearCorrect;
  final RecitationResultCallback? onResult;

  @override
  State<_RecitationSheet> createState() => _RecitationSheetState();
}

class _RecitationSheetState extends State<_RecitationSheet> with WidgetsBindingObserver {
  final _rec = AudioRecorder();
  _Stage _stage = _Stage.checking;
  double _progress = 0;
  String? _error;
  int _graceMs = 2500;

  StreamSubscription<Uint8List>? _sub;
  SpeechEndpoint? _ep;
  final _pcm = BytesBuilder(copy: false);
  bool _paused = false;
  int _revealed = 0;
  bool _transcribing = false;
  int _lastPartialBytes = 0;
  // Live reveal reads only audio from here on (plus a short overlap), so
  // each pass stays fast however long the recitation runs.
  int _windowStart = 0;
  Timer? _ticker;

  List<AlignedWord> _aligned = const [];
  RecitationSummary? _summary;

  late final List<String> _words =
      widget.verified.split(RegExp(r'\s+')).where((w) => unitsOf(w).isNotEmpty).toList();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SharedPreferences.getInstance().then((p) {
      final g = p.getInt(_graceKey);
      if (g != null && mounted) setState(() => _graceMs = g);
    }).catchError((_) {});
    _boot();
  }

  Future<void> _boot() async {
    final ok = await RecitationModel.isInstalled();
    if (!mounted) return;
    if (ok) {
      await _start();
    } else {
      setState(() => _stage = _Stage.needsModel);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    // Never keep the microphone open when the app leaves the screen.
    if (s != AppLifecycleState.resumed && _stage == _Stage.listening) {
      _finish(manual: true);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    _sub?.cancel();
    _rec.stop().catchError((_) => null).whenComplete(_rec.dispose);
    super.dispose();
  }

  Future<void> _download() async {
    setState(() => _stage = _Stage.downloading);
    final ok = await RecitationModel.download(
      onProgress: (p) => mounted ? setState(() => _progress = p) : null,
    );
    if (!mounted) return;
    if (ok) {
      await _start();
    } else {
      setState(() {
        _stage = _Stage.error;
        _error = AppLocalizations.of(context).recitationFailed;
      });
    }
  }

  Future<void> _start() async {
    final l = AppLocalizations.of(context);
    if (!await _rec.hasPermission()) {
      if (!mounted) return;
      setState(() {
        _stage = _Stage.error;
        _error = l.recitationNoMic;
      });
      return;
    }
    _pcm.clear();
    _lastPartialBytes = 0;
    _windowStart = 0;
    _revealed = 0;
    _paused = false;
    _ep = SpeechEndpoint(graceMs: _graceMs);
    final stream = await _rec.startStream(const RecordConfig(
      encoder: AudioEncoder.pcm16bits,
      sampleRate: 16000,
      numChannels: 1,
    ));
    _sub = stream.listen(_onAudio);
    _ticker = Timer.periodic(const Duration(seconds: 3), (_) => _partial());
    if (mounted) setState(() => _stage = _Stage.listening);
  }

  void _onAudio(Uint8List bytes) {
    if (_paused || _ep == null) return;
    _pcm.add(bytes);
    final st = _ep!.add(samplesOf(bytes));
    if (mounted) setState(() {});
    if (st == SpeechState.ended) _finish();
  }

  Future<String> _transcribeBytes(Uint8List pcm) async {
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}/wird_recitation_${pcm.length}.wav');
    try {
      await f.writeAsBytes(wavBytes(pcm), flush: true);
      return await RecitationModel.transcribe(f.path);
    } finally {
      if (f.existsSync()) f.deleteSync(); // the recording is never kept
    }
  }

  /// Live reveal: every few seconds, transcribe only the audio since the
  /// last revealed word (with a short overlap) and move the reveal on.
  /// Re-reading everything each time got slower as the recitation grew
  /// (~30 s per pass on a phone past 30 s of audio) — see live_reveal.dart.
  Future<void> _partial() async {
    if (_stage != _Stage.listening || _transcribing || _paused) return;
    if (_ep == null || !_ep!.heardSpeech) return;
    final bytes = _pcm.toBytes();
    if (bytes.length - _lastPartialBytes < 16000 * 2 * 2) return; // < 2 s new
    _transcribing = true;
    _lastPartialBytes = bytes.length;
    const bytesPerSec = 16000 * 2;
    try {
      final from = (_windowStart - (bytesPerSec * 3 ~/ 2)).clamp(0, bytes.length);
      final heard = await _transcribeBytes(Uint8List.sublistView(bytes, from & ~1));
      if (mounted && _stage == _Stage.listening) {
        final p = advanceReveal(widget.verified, _revealed, heard);
        if (p > _revealed) {
          _windowStart = bytes.length;
          setState(() => _revealed = p);
        } else if (bytes.length - _windowStart > 12 * bytesPerSec) {
          // Nothing matched for a while: don't let the window grow forever.
          _windowStart = bytes.length - 4 * bytesPerSec;
        }
      }
    } catch (_) {
      // A failed partial pass only delays the reveal.
    } finally {
      _transcribing = false;
    }
  }

  /// The whole recitation, read in pieces cut at pauses: the model drops
  /// words from audio much longer than ~30 s.
  Future<String> _transcribeAll(Uint8List pcm) async {
    final samples = samplesOf(pcm);
    final parts = <String>[];
    var start = 0;
    for (final end in pauseCuts(samples)) {
      parts.add(await _transcribeBytes(Uint8List.sublistView(pcm, start * 2, end * 2)));
      start = end;
    }
    return parts.join(' ');
  }

  Future<void> _finish({bool manual = false}) async {
    if (_stage != _Stage.listening) return;
    _ticker?.cancel();
    await _sub?.cancel();
    _sub = null;
    await _rec.stop();
    if (manual) _ep?.stop();
    if (!mounted) return;
    if (!(_ep?.heardSpeech ?? false)) {
      setState(() {
        _stage = _Stage.error;
        _error = AppLocalizations.of(context).recitationNothingHeard;
      });
      return;
    }
    setState(() => _stage = _Stage.working);
    try {
      while (_transcribing) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      final heard = await _transcribeAll(_pcm.toBytes());
      _pcm.clear();
      final aligned = alignRecitation(widget.verified, heard);
      final summary = summarise(aligned);
      widget.onResult?.call(summary);
      if (!mounted) return;
      summary.problems == 0 && summary.assessed > 0 ? Haptics.success() : Haptics.wrong();
      setState(() {
        _aligned = aligned;
        _summary = summary;
        _stage = _Stage.result;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _stage = _Stage.error;
        _error = AppLocalizations.of(context).recitationFailed;
      });
    }
  }

  Future<void> _togglePause() async {
    if (_paused) {
      await _rec.resume();
    } else {
      await _rec.pause();
    }
    setState(() => _paused = !_paused);
  }

  Future<void> _setGrace(int ms) async {
    setState(() => _graceMs = ms);
    try {
      (await SharedPreferences.getInstance()).setInt(_graceKey, ms);
    } catch (_) {}
  }

  // ---------------------------------------------------------------- UI

  Widget _liveText(ColorScheme scheme) => Directionality(
        textDirection: TextDirection.rtl,
        child: Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            for (var i = 0; i < _words.length; i++)
              AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: i < _revealed ? 1 : 0.12,
                child: Text(
                  _words[i],
                  style: quranTextStyle.copyWith(
                    fontSize: 24,
                    color: i == _revealed ? scheme.primary : scheme.onSurface,
                    decoration: i == _revealed ? TextDecoration.underline : null,
                  ),
                ),
              ),
          ],
        ),
      );

  Widget _resultText(ColorScheme scheme) {
    TextStyle styleFor(AlignedWord w) {
      final base = quranTextStyle.copyWith(fontSize: 24, color: scheme.onSurface);
      if (w.confidence == Confidence.low && w.kind != EventKind.ok) {
        return base.copyWith(color: scheme.outline, decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.dotted);
      }
      return switch (w.kind) {
        EventKind.ok => base,
        EventKind.omission => base.copyWith(color: scheme.error, decoration: TextDecoration.lineThrough),
        EventKind.substitution || EventKind.order || EventKind.vowel => base.copyWith(
            color: scheme.tertiary, decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.wavy),
        EventKind.insertion || EventKind.repetition => base.copyWith(fontSize: 18, color: scheme.outline),
      };
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          for (final w in _aligned)
            Semantics(
              label: '${w.verified ?? w.heard} ${w.kind.name}',
              child: Text(
                w.verified ?? '(${w.heard})',
                style: styleFor(w),
              ),
            ),
        ],
      ),
    );
  }

  Widget _legend(AppLocalizations l, ColorScheme scheme, TextTheme t) {
    Widget row(IconData icon, Color c, String s) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(children: [
            Icon(icon, size: 16, color: c),
            const SizedBox(width: 8),
            Expanded(child: Text(s, style: t.bodySmall)),
          ]),
        );
    return Column(children: [
      row(Icons.remove_circle_outline, scheme.error, l.recitationKeyMissed),
      row(Icons.help_outline, scheme.tertiary, l.recitationKeyPossible),
      row(Icons.more_horiz, scheme.outline, l.recitationKeyUnsure),
      row(Icons.add_circle_outline, scheme.outline, l.recitationKeyExtra),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final secs = ((_ep?.elapsedMs ?? 0) / 1000).floor();
    Widget body;
    switch (_stage) {
      case _Stage.checking:
        body = const Center(child: CircularProgressIndicator());
      case _Stage.working:
        body = Column(children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 12),
          Text(l.recitationWorking),
        ]);
      case _Stage.needsModel:
        body = FilledButton(onPressed: _download, child: Text(l.recitationDownload));
      case _Stage.downloading:
        body = LinearProgressIndicator(value: _progress);
      case _Stage.listening:
        final st = _ep?.state;
        final status = _paused
            ? l.recitationPausedHint
            : st == SpeechState.speaking
                ? l.recitationListening
                : st == SpeechState.pausing
                    ? l.recitationPausedHint
                    : l.recitationWaiting;
        body = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Icon(_paused ? Icons.mic_off_rounded : Icons.mic_rounded, color: scheme.error),
              const SizedBox(width: 8),
              Expanded(child: Text(status, style: t.titleSmall)),
              Text('${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}', style: t.labelMedium),
            ]),
            const SizedBox(height: 6),
            LinearProgressIndicator(value: _paused ? 0 : (_ep?.level ?? 0)),
            const SizedBox(height: 4),
            Text(l.recitationPrivacy, style: t.bodySmall),
            const SizedBox(height: 16),
            _liveText(scheme),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _togglePause,
                  child: Text(_paused ? l.recitationResume : l.recitationPause),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _finish(manual: true),
                  child: Text(l.recitationFinish),
                ),
              ),
            ]),
          ],
        );
      case _Stage.result:
        final s = _summary!;
        body = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.recitationResult(s.correct, s.assessed), style: t.titleMedium, textAlign: TextAlign.center),
            if (s.uncertain > 0)
              Text(l.recitationUncertain(s.uncertain), style: t.bodySmall, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            _resultText(scheme),
            const SizedBox(height: 12),
            _legend(l, scheme, t),
            const SizedBox(height: 12),
            Row(children: [
              if (widget.onHearCorrect != null) ...[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: widget.onHearCorrect,
                    icon: const Icon(Icons.volume_up_rounded),
                    label: Text(l.recitationHearCorrect),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: FilledButton.icon(
                  onPressed: _start,
                  icon: const Icon(Icons.mic_rounded),
                  label: Text(l.recitationRetry),
                ),
              ),
            ]),
            const SizedBox(height: 8),
            Text(l.recitationTeacherNote, style: t.bodySmall, textAlign: TextAlign.center),
          ],
        );
      case _Stage.error:
        body = Column(children: [
          Text(_error ?? l.recitationFailed, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: _boot, child: Text(l.recitationRetry)),
        ]);
    }
    final canSetGrace = _stage != _Stage.listening && _stage != _Stage.working;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.recitationTitle, style: t.titleLarge),
            const SizedBox(height: 8),
            Text(l.recitationIntro, style: t.bodySmall),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: Text(l.recitationWaitLabel, style: t.labelMedium)),
              SegmentedButton<int>(
                showSelectedIcon: false,
                segments: [
                  for (final g in _graceChoices)
                    ButtonSegment(value: g, label: Text(l.recitationSeconds((g / 1000).toString().replaceAll('.0', '')))),
                ],
                selected: {_graceMs},
                onSelectionChanged: canSetGrace ? (v) => _setGrace(v.first) : null,
              ),
            ]),
            const SizedBox(height: 16),
            body,
          ],
        ),
      ),
    );
  }
}
