/// Decides when a learner starts reciting, pauses, and has finished — from
/// microphone level alone, so recitation needs one tap and no "Done" button.
/// Pure Dart: feed it 16-bit PCM frames; it never touches the microphone.
///
/// - The first ~0.5 s sets the room's noise floor.
/// - Speech = level clearly above that floor for a short run of frames.
/// - A pause shorter than [graceMs] is a normal breath or waqf, not the end.
/// - Silence longer than [graceMs] after speech ends the attempt.
/// - [maxMs] caps a single attempt.
library;

import 'dart:math' as math;
import 'dart:typed_data';

enum SpeechState { calibrating, waiting, speaking, pausing, ended }

class SpeechEndpoint {
  SpeechEndpoint({
    this.graceMs = 2500,
    this.maxMs = 120000,
    this.noWordsTimeoutMs = 12000,
    this.sampleRate = 16000,
  });

  /// Silence after speech that counts as "finished". User-configurable.
  final int graceMs;
  final int maxMs;

  /// No speech at all for this long: end (nothing to assess).
  final int noWordsTimeoutMs;
  final int sampleRate;

  SpeechState _state = SpeechState.calibrating;
  SpeechState get state => _state;

  int _elapsedMs = 0;
  int get elapsedMs => _elapsedMs;
  int _calibMs = 0;
  double _floor = 0;
  int _loudRunMs = 0;
  int _silentRunMs = 0;
  int _speechMs = 0;

  /// Total time spent speaking (for "nothing heard" checks and stats).
  int get speechMs => _speechMs;

  /// The level (0..1) of the last frame, for a live meter.
  double level = 0;

  bool get heardSpeech => _speechMs > 300;

  /// Why the attempt ended, once [state] is [SpeechState.ended].
  String? endReason;

  static double rms(Int16List s) {
    if (s.isEmpty) return 0;
    var sum = 0.0;
    for (final v in s) {
      sum += v * v.toDouble();
    }
    return math.sqrt(sum / s.length) / 32768.0;
  }

  /// Feeds one frame (any length; ~20–100 ms is typical). Returns the state.
  SpeechState add(Int16List frame) {
    if (_state == SpeechState.ended) return _state;
    final ms = (frame.length * 1000 / sampleRate).round();
    _elapsedMs += ms;
    final r = rms(frame);
    level = math.min(1, r * 8);

    if (_state == SpeechState.calibrating) {
      _calibMs += ms;
      _floor = _floor == 0 ? r : (_floor * 0.8 + r * 0.2);
      if (_calibMs >= 500) _state = SpeechState.waiting;
      return _state;
    }

    // Speech threshold: well above the floor, with an absolute minimum so a
    // silent room doesn't make every rustle "speech".
    final threshold = math.max(_floor * 3.0, 0.012);
    final loud = r > threshold;
    if (!loud && _state != SpeechState.speaking) {
      // Track slow changes in background noise while nobody is speaking.
      _floor = _floor * 0.98 + r * 0.02;
    }

    if (loud) {
      _loudRunMs += ms;
      _silentRunMs = 0;
      if (_loudRunMs >= 120) {
        _speechMs += ms;
        _state = SpeechState.speaking;
      }
    } else {
      _loudRunMs = 0;
      _silentRunMs += ms;
      if (_state == SpeechState.speaking) _state = SpeechState.pausing;
      if (_state == SpeechState.pausing && _silentRunMs >= graceMs) {
        _end('silence');
      }
    }
    if (_state == SpeechState.waiting && _elapsedMs >= noWordsTimeoutMs) {
      _end('no_speech');
    }
    if (_elapsedMs >= maxMs) _end('max_length');
    return _state;
  }

  void _end(String why) {
    _state = SpeechState.ended;
    endReason = why;
  }

  /// Manual stop (Stop button, app paused, sheet closed).
  void stop() => _end('manual');
}
