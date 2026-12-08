import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:just_audio/just_audio.dart';

import 'ayah_audio_service.dart';
import 'ui_sounds.dart';

/// Background recitation: one [AudioHandler] that mirrors the app's single
/// recitation player ([AyahAudioService]) to Android's media session, so
/// playback continues with the screen off and shows lock-screen controls.
/// The adhan and settings preview players stay plain just_audio players and
/// are not affected.
WirdAudioHandler? _handler;

/// Starts the media service. Call once before runApp. No-op on web; a
/// failure only disables background play, it never blocks startup.
Future<void> initBackgroundAudio() async {
  if (kIsWeb || _handler != null) return;
  try {
    _handler = await AudioService.init(
      builder: WirdAudioHandler.new,
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'wird.recitation',
        androidNotificationChannelName: 'Quran recitation',
        androidNotificationOngoing: true,
        androidStopForegroundOnPause: true,
        androidNotificationIcon: 'mipmap/ic_launcher',
      ),
    );
  } catch (e) {
    debugPrint('Background audio unavailable: $e');
  }
}

/// Connects [service] to the media session (called when the recitation
/// player is created).
void attachBackgroundAudio(AyahAudioService service) =>
    _handler?.attach(service);

class WirdAudioHandler extends BaseAudioHandler with SeekHandler {
  AyahAudioService? _service;
  final _subs = <StreamSubscription<dynamic>>[];

  void attach(AyahAudioService service) {
    for (final s in _subs) {
      s.cancel();
    }
    _subs.clear();
    _service = service;
    final p = service.player;
    _subs.add(p.playbackEventStream.listen((_) => _broadcast(p),
        onError: (Object _, StackTrace _) {}));
    _subs.add(p.playingStream.listen((_) => _broadcast(p)));
    _subs.add(p.currentIndexStream.listen((_) => _updateItem(p)));
    _subs.add(p.durationStream.listen((_) => _updateItem(p)));
  }

  void _updateItem(AudioPlayer p) {
    final s = _service;
    final surah = s?.loadedSurah;
    final ayahs = s?.loadedAyahs;
    if (s == null || surah == null || ayahs == null || ayahs.isEmpty) return;
    final i = (p.currentIndex ?? 0).clamp(0, ayahs.length - 1);
    mediaItem.add(MediaItem(
      id: '$surah:${ayahs[i]}',
      title: 'Surah $surah · Ayah ${ayahs[i]}',
      album: 'Quran',
      artist: s.reciter,
      duration: p.duration,
    ));
  }

  void _broadcast(AudioPlayer p) {
    final playing = p.playing;
    UiSounds.quranPlaying = playing;
    playbackState.add(playbackState.value.copyWith(
      controls: [
        MediaControl.skipToPrevious,
        playing ? MediaControl.pause : MediaControl.play,
        MediaControl.stop,
        MediaControl.skipToNext,
      ],
      systemActions: const {MediaAction.seek},
      androidCompactActionIndices: const [0, 1, 3],
      processingState: switch (p.processingState) {
        ProcessingState.idle => AudioProcessingState.idle,
        ProcessingState.loading => AudioProcessingState.loading,
        ProcessingState.buffering => AudioProcessingState.buffering,
        ProcessingState.ready => AudioProcessingState.ready,
        ProcessingState.completed => AudioProcessingState.completed,
      },
      playing: playing,
      updatePosition: p.position,
      bufferedPosition: p.bufferedPosition,
      speed: p.speed,
      queueIndex: p.currentIndex,
    ));
  }

  @override
  Future<void> play() async => _service?.resume();

  @override
  Future<void> pause() async => _service?.pause();

  @override
  Future<void> stop() async {
    await _service?.stop();
    await super.stop();
  }

  @override
  Future<void> seek(Duration position) async =>
      _service?.player.seek(position);

  @override
  Future<void> skipToNext() async {
    final p = _service?.player;
    final n = _service?.loadedAyahs?.length ?? 0;
    final i = p?.currentIndex ?? 0;
    if (p != null && i + 1 < n) await _service!.seekToIndex(i + 1);
  }

  @override
  Future<void> skipToPrevious() async {
    final p = _service?.player;
    final i = p?.currentIndex ?? 0;
    if (p != null && i > 0) await _service!.seekToIndex(i - 1);
  }
}
