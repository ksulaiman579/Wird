/// Live reveal and long-recitation helpers. Pure Dart, no Flutter imports.
///
/// Measured 2026-12-05 (tool/recitation_eval/reveal_sim.py, al-Fatihah by
/// Husary, 47.6 s): re-transcribing all audio so far every 3 s took ~0.5 s
/// per pass up to 30 s of audio, then 5–7 s on a PC (est. ~30 s on a phone),
/// and the model dropped words past 30 s (23 of 29 heard). Reading only the
/// new audio kept every pass at ~0.35 s and heard all 29 words.
library;

import 'dart:math' as math;
import 'dart:typed_data';

import 'recitation_align.dart';

/// Moves the reveal forward using the transcript of the latest chunk of
/// audio only. The chunk overlaps the previous one, so its first words may
/// repeat words already revealed: matching starts a few words back, and the
/// reveal never moves backwards.
int advanceReveal(String verified, int revealed, String chunkHeard) {
  final v = _words(verified), h = _words(chunkHeard);
  var vi = math.max(0, revealed - 3);
  for (final w in h) {
    // Look a little ahead so one skipped or misheard word doesn't freeze it.
    // Search from the matching point up to a few words past the reveal.
    final limit = math.min(math.max(vi, revealed) + 3, v.length);
    for (var k = vi; k < limit; k++) {
      if (letterSimilarity(v[k], w) >= 0.75) {
        vi = k + 1;
        break;
      }
    }
  }
  return math.max(revealed, math.min(vi, v.length));
}

List<String> _words(String s) => s
    .replaceAll(RegExp('[۝٠-٩\\d]+'), ' ')
    .split(RegExp(r'\s+'))
    .where((w) => unitsOf(w).isNotEmpty)
    .toList();

/// Sample offsets where a recording should be cut before transcribing it.
///
/// The model skips whole ayahs inside longer audio, so the recording is cut
/// at every real pause (a breath or waqf: [minPause] of quiet, judged
/// against the recording's own average loudness), then neighbouring pieces
/// are joined back up to about [mergeSec]. A stretch longer than [maxSec]
/// with no pause is cut at its quietest point.
///
/// Tuned on reciter audio (tool/recitation_eval): words correct went from
/// 18/29 (whole al-Fatihah at once) to 29/29 for Husary and Alafasy, 27/29
/// for Minshawi, 55/58 for a 94 s double recitation.
///
/// Returns the end offset of each piece; the last is `samples.length`.
List<int> pauseCuts(
  Int16List samples, {
  int rate = 16000,
  double mergeSec = 8,
  double maxSec = 25,
  double minPause = 0.3,
}) {
  final frame = rate ~/ 50; // 20 ms
  final n = samples.length ~/ frame;
  if (n == 0) return [samples.length];
  final energy = List<double>.filled(n, 0);
  var sum = 0.0;
  for (var f = 0; f < n; f++) {
    var e = 0.0;
    for (var i = f * frame; i < (f + 1) * frame; i++) {
      e += samples[i] * samples[i].toDouble();
    }
    energy[f] = e / frame;
    sum += energy[f];
  }
  final quiet = 0.08 * sum / n;

  // Middle of every quiet run long enough to be a pause.
  final pauses = <int>[];
  var run = 0;
  for (var f = 0; f <= n; f++) {
    if (f < n && energy[f] < quiet) {
      run++;
      continue;
    }
    if (run * frame >= minPause * rate) {
      final mid = (f - run ~/ 2) * frame;
      if (mid > rate ~/ 2 && mid < samples.length - rate ~/ 2) pauses.add(mid);
    }
    run = 0;
  }

  // Join neighbouring pieces up to mergeSec.
  final cuts = <int>[];
  var start = 0, last = 0;
  for (final c in [...pauses, samples.length]) {
    if (c - start > mergeSec * rate && last > start) {
      cuts.add(last);
      start = last;
    }
    last = c;
  }
  cuts.add(samples.length);

  // Safety net: a piece with no pause in it that is still too long.
  final out = <int>[];
  var from = 0;
  for (final c in cuts) {
    while (c - from > maxSec * rate) {
      // Frames between 60% and 100% of maxSec into this piece.
      final loF = (from + (maxSec * rate * 0.6).round()) ~/ frame;
      final hiF = math.min((from + (maxSec * rate).round()) ~/ frame, n - 1);
      var best = hiF;
      for (var f = loF; f < hiF; f++) {
        if (energy[f] < energy[best]) best = f;
      }
      final cut = (best * frame).clamp(from + frame, c - frame);
      out.add(cut);
      from = cut;
    }
    out.add(c);
    from = c;
  }
  // A scrap under 1 s (e.g. after the last breath) makes the model invent
  // words: fold it into the piece before it.
  for (var k = out.length - 1; k > 0; k--) {
    final prev = k > 1 ? out[k - 2] : 0;
    if (out[k] - out[k - 1] < rate || out[k - 1] - prev < rate) {
      out.removeAt(k - 1);
    }
  }
  return out;
}
