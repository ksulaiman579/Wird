import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:just_audio/just_audio.dart';

/// Optional soft interface sounds (tasbih tick, completion chime). Off by
/// default ([enabled] is the user's setting). They never play while Quran
/// recitation is playing ([quranPlaying] is kept up to date by the
/// recitation audio handler) and they don't take audio focus, so they
/// never pause or duck anything. The two sounds were generated for Wird
/// (no third-party audio, no licence needed).
abstract final class UiSounds {
  static bool enabled = false;
  static bool quranPlaying = false;

  static AudioPlayer? _tick;
  static AudioPlayer? _complete;

  static Future<AudioPlayer> _player(String asset) async {
    final p = AudioPlayer(
      androidApplyAudioAttributes: false,
      handleAudioSessionActivation: false,
      handleInterruptions: false,
    );
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      await p.setAndroidAudioAttributes(const AndroidAudioAttributes(
        contentType: AndroidAudioContentType.sonification,
        usage: AndroidAudioUsage.assistanceSonification,
      ));
    }
    await p.setAsset(asset);
    await p.setVolume(0.6);
    return p;
  }

  static Future<void> _play(AudioPlayer? Function() get,
      void Function(AudioPlayer) set, String asset) async {
    if (!enabled || quranPlaying) return;
    try {
      var p = get();
      if (p == null) {
        p = await _player(asset);
        set(p);
      }
      await p.seek(Duration.zero);
      await p.play();
    } catch (_) {
      // A sound is never important enough to surface an error.
    }
  }

  static Future<void> tick() =>
      _play(() => _tick, (p) => _tick = p, 'assets/audio/ui/tick.wav');

  static Future<void> complete() => _play(
      () => _complete, (p) => _complete = p, 'assets/audio/ui/complete.wav');
}
