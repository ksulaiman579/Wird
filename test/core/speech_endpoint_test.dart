import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/recitation/speech_endpoint.dart';

// 50 ms frames at 16 kHz.
Int16List frame(double amp, [int seed = 0]) {
  final r = math.Random(seed);
  return Int16List.fromList(List.generate(800, (i) => ((r.nextDouble() * 2 - 1) * amp * 32767).round()));
}

SpeechState feed(SpeechEndpoint e, double amp, int ms) {
  var s = e.state;
  for (var t = 0; t < ms; t += 50) {
    s = e.add(frame(amp, t));
  }
  return s;
}

void main() {
  test('calibrates, then waits quietly', () {
    final e = SpeechEndpoint();
    expect(feed(e, 0.002, 500), SpeechState.waiting);
    expect(feed(e, 0.002, 2000), SpeechState.waiting);
  });

  test('speech starts after a short loud run, not a single click', () {
    final e = SpeechEndpoint();
    feed(e, 0.002, 500);
    expect(e.add(frame(0.2)), isNot(SpeechState.speaking));
    feed(e, 0.002, 200);
    expect(feed(e, 0.2, 400), SpeechState.speaking);
  });

  test('a pause shorter than the grace period does not end the attempt', () {
    final e = SpeechEndpoint(graceMs: 2500);
    feed(e, 0.002, 500);
    feed(e, 0.2, 2000);
    expect(feed(e, 0.002, 1500), SpeechState.pausing);
    expect(feed(e, 0.2, 1000), SpeechState.speaking);
  });

  test('silence longer than the grace period ends it', () {
    final e = SpeechEndpoint(graceMs: 1500);
    feed(e, 0.002, 500);
    feed(e, 0.2, 2000);
    expect(feed(e, 0.002, 1600), SpeechState.ended);
    expect(e.endReason, 'silence');
    expect(e.heardSpeech, isTrue);
  });

  test('a longer grace setting waits longer', () {
    final e = SpeechEndpoint(graceMs: 4000);
    feed(e, 0.002, 500);
    feed(e, 0.2, 1000);
    expect(feed(e, 0.002, 3000), SpeechState.pausing);
  });

  test('no speech at all times out with a reason', () {
    final e = SpeechEndpoint(noWordsTimeoutMs: 3000);
    expect(feed(e, 0.002, 3500), SpeechState.ended);
    expect(e.endReason, 'no_speech');
    expect(e.heardSpeech, isFalse);
  });

  test('moderate steady background noise is not speech', () {
    final e = SpeechEndpoint();
    feed(e, 0.03, 500); // noisy room sets a higher floor
    expect(feed(e, 0.035, 3000), SpeechState.waiting);
    expect(feed(e, 0.3, 400), SpeechState.speaking);
  });

  test('max length and manual stop end the attempt', () {
    final e = SpeechEndpoint(maxMs: 2000);
    feed(e, 0.002, 500);
    expect(feed(e, 0.2, 2000), SpeechState.ended);
    expect(e.endReason, 'max_length');
    final m = SpeechEndpoint()..stop();
    expect(m.state, SpeechState.ended);
    expect(m.endReason, 'manual');
  });
}
