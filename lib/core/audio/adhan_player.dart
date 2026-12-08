import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:just_audio/just_audio.dart';

/// A player for the adhan that uses the phone's **alarm** volume, not media
/// volume, so the adhan is heard even when media is muted (W2-001).
/// It opts out of the app-wide speech audio session so the recitation
/// player's settings can't switch it back to media.
AudioPlayer newAdhanPlayer() => AudioPlayer(
      androidApplyAudioAttributes: false,
      handleAudioSessionActivation: false,
      handleInterruptions: false,
    );

/// Loads the bundled adhan into [player] on the alarm stream.
Future<void> loadAdhan(AudioPlayer player) async {
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    await player.setAndroidAudioAttributes(const AndroidAudioAttributes(
      contentType: AndroidAudioContentType.sonification,
      usage: AndroidAudioUsage.alarm,
    ));
  }
  await player.setAsset('assets/audio/adhan.ogg');
}
