import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:whisper_ggml/whisper_ggml.dart';

/// Tarteel's Quran Whisper model (Apache-2.0), converted to whisper.cpp and
/// hosted on the Wird GitHub release `recitation-model-v1`.
class RecitationModel {
  static const url =
      'https://github.com/ksulaiman579/Wird/releases/download/recitation-model-v1/ggml-tarteel-tiny-ar-quran.bin';
  static const sha256Hex =
      'be91323bd8cf79cf8b2c9093df43889857ee44922457c72483b9ee2f23747836';
  static const sizeBytes = 77691713;

  /// The plugin loads `WhisperModel.tiny` from this path, so the Tarteel
  /// file is stored there instead of the stock tiny model.
  static const slot = WhisperModel.tiny;

  static Future<File> _file() async =>
      File(await WhisperController().getPath(slot));

  static Future<bool> isInstalled() async {
    final f = await _file();
    return f.existsSync() && f.lengthSync() == sizeBytes;
  }

  /// Downloads, checks SHA-256, then moves into place. Returns false on any
  /// failure (the partial file is removed).
  static Future<bool> download({void Function(double)? onProgress}) async {
    final target = await _file();
    final tmp = File('${target.path}.part');
    try {
      final res = await http.Client().send(http.Request('GET', Uri.parse(url)));
      if (res.statusCode != 200) return false;
      final sink = tmp.openWrite();
      var got = 0;
      await for (final chunk in res.stream) {
        sink.add(chunk);
        got += chunk.length;
        onProgress?.call(got / sizeBytes);
      }
      await sink.close();
      final digest = await sha256.bind(tmp.openRead()).first;
      if (digest.toString() != sha256Hex) {
        await tmp.delete();
        return false;
      }
      await target.parent.create(recursive: true);
      await tmp.rename(target.path);
      return true;
    } catch (_) {
      if (tmp.existsSync()) await tmp.delete();
      return false;
    }
  }

  /// Transcribes a 16 kHz mono WAV recording in Arabic.
  static Future<String> transcribe(String wavPath) async {
    final r = await WhisperController().transcribe(
      model: slot,
      audioPath: wavPath,
      lang: 'ar',
      suppressNonSpeechTokens: true,
      noContext: true,
    );
    return r?.transcription.text ?? '';
  }
}
