/// Letter- and vowel-aware alignment of a recitation transcript with the
/// verified Quran text. Pure Dart, no Flutter.
///
/// The verified text is never changed. Both sides are split into words and
/// each word into units: one base letter plus the marks on it (fatha, kasra,
/// damma, sukun, shadda, tanween, superscript alif). Words are aligned with a
/// similarity-aware edit distance, so a mispronounced word becomes a
/// *substitution* instead of "missed + extra". Inside aligned words, units
/// are compared letter by letter and mark by mark.
///
/// Confidence is deliberately cautious (brief v4 §3.3):
/// - high: a whole word clearly missing between two words that were heard;
/// - medium: a word heard but with different letters ("possible issue");
/// - low: vowel-mark differences, or anything the transcript can't support
///   (e.g. the transcript has no vowel marks at all). Low findings are shown
///   as "couldn't assess", never as a mistake.
library;

import 'dart:math' as math;

enum EventKind {
  ok,
  omission, // verified word not heard
  insertion, // heard a word that isn't in the text
  repetition, // the previous word said again
  substitution, // word heard with different letters
  vowel, // letters right, vowel marks differ
  order, // word heard, but out of place
}

enum Confidence { high, medium, low }

/// One letter of a word with its marks, e.g. "بِ" -> base "ب", marks "ِ".
class Unit {
  const Unit(this.base, this.marks);
  final String base;
  final String marks;
  @override
  String toString() => '$base$marks';
}

class AlignedWord {
  const AlignedWord({
    required this.kind,
    required this.confidence,
    this.verified,
    this.verifiedIndex,
    this.heard,
    this.letterDiffs = const [],
  });

  final EventKind kind;
  final Confidence confidence;

  /// The original verified word (null for insertions/repetitions).
  final String? verified;
  final int? verifiedIndex;

  /// The transcribed word (null for omissions).
  final String? heard;

  /// Unit positions (in the verified word) whose letter or marks differ.
  final List<int> letterDiffs;

  bool get isProblem => kind != EventKind.ok;

  @override
  String toString() =>
      '${kind.name}/${confidence.name}:${verified ?? ''}|${heard ?? ''}${letterDiffs.isEmpty ? '' : letterDiffs}';
}

// Harakat and Quranic marks that sit on a letter.
const _vowelMarks = 'ًٌٍَُِّْ';
// Quranic annotation signs (waqf marks, small high letters, etc.) - ignored.
final _annotation = RegExp('[ؐ-ؚٓ-ٟۖ-ۭـ]');
final _letter = RegExp('[ء-يٱ]');

/// Uthmani-only spellings rewritten the way plain Arabic writes the same
/// sound, so a correct recitation transcribed in plain spelling matches.
String _plainSpelling(String word) => word
    .replaceAll('ۡ', 'ْ')
    // Iqlab / open tanween marks: the same tanween in plain spelling.
    .replaceAll('ُۢ', 'ٌ')
    .replaceAll('َۢ', 'ً')
    .replaceAll('ِۭ', 'ٍ')
    .replaceAll('ࣰ', 'ً')
    .replaceAll('ࣱ', 'ٌ')
    .replaceAll('ࣲ', 'ٍ')
    // Hamza + alif at the start is written آ (ءَامَنُوا -> آمَنُوا).
    .replaceFirst(RegExp('^ءَ?ا'), 'آ')
    .replaceAll(_annotation, '');

String _unifyBase(String c) => switch (c) {
      'أ' || 'إ' || 'آ' || 'ٱ' => 'ا',
      'ى' => 'ي',
      'ة' => 'ه',
      'ؤ' || 'ئ' => 'ء',
      _ => c,
    };

/// Splits a word into letter units. Marks are kept in a fixed order so that
/// "shadda+fatha" and "fatha+shadda" compare equal.
List<Unit> unitsOf(String word, {bool daggerAsAlif = true}) {
  final out = <Unit>[];
  // Uthmani script: the small high sukun is a sukun; the superscript (dagger)
  // alif is a long "a" that plain spelling writes either as a full alif
  // (مالك) or not at all (الرحمن) — callers try both.
  final w = _plainSpelling(word);
  for (final ch in w.split('')) {
    if (ch == 'ٰ') {
      if (daggerAsAlif) out.add(const Unit('ا', ''));
    } else if (_letter.hasMatch(ch)) {
      out.add(Unit(_unifyBase(ch), ''));
    } else if (_vowelMarks.contains(ch) && out.isNotEmpty) {
      final last = out.removeLast();
      final m = (last.marks + ch).split('')..sort();
      out.add(Unit(last.base, m.join()));
    }
  }
  return out;
}

List<String> _words(String s) => s
    .replaceAll(RegExp('[۝٠-٩\\d]+'), ' ') // ayah numbers
    .split(RegExp(r'\s+'))
    .where((w) => unitsOf(w).isNotEmpty)
    .toList();

String _bare(List<Unit> u) => u.map((x) => x.base).join();

/// Letter similarity of two words (0..1), ignoring vowel marks.
double letterSimilarity(String a, String b) {
  final y = _bare(unitsOf(b));
  double sim(String x) {
    if (x.isEmpty && y.isEmpty) return 1;
    final d = _lev(x.split(''), y.split(''));
    return 1 - d / math.max(x.length, y.length);
  }

  // Either spelling of a dagger alif may be the one the transcript used.
  return math.max(
    sim(_bare(unitsOf(a))),
    sim(_bare(unitsOf(a, daggerAsAlif: false))),
  );
}

int _lev<T>(List<T> a, List<T> b) {
  var prev = List<int>.generate(b.length + 1, (j) => j);
  for (var i = 1; i <= a.length; i++) {
    final cur = List<int>.filled(b.length + 1, 0)..[0] = i;
    for (var j = 1; j <= b.length; j++) {
      cur[j] = math.min(
        math.min(prev[j] + 1, cur[j - 1] + 1),
        prev[j - 1] + (a[i - 1] == b[j - 1] ? 0 : 1),
      );
    }
    prev = cur;
  }
  return prev[b.length];
}

/// Below this letter similarity two words are treated as different words.
const substitutionThreshold = 0.5;

/// Aligns [heard] with [verified]. The result follows the verified order,
/// with insertions placed where they were heard.
List<AlignedWord> alignRecitation(String verified, String heard) {
  final v = _words(verified), h = _words(heard);
  final n = v.length, m = h.length;
  final transcriptHasMarks =
      h.any((w) => unitsOf(w).any((u) => u.marks.isNotEmpty));

  // Edit-distance DP over words: match cost depends on letter similarity.
  double sub(int i, int j) {
    final s = letterSimilarity(v[i], h[j]);
    return s >= substitutionThreshold ? 1 - s : 2.0; // 2 = never better than del+ins
  }

  final dp = List.generate(n + 1, (_) => List<double>.filled(m + 1, 0));
  for (var i = 1; i <= n; i++) {
    dp[i][0] = i.toDouble();
  }
  for (var j = 1; j <= m; j++) {
    dp[0][j] = j.toDouble();
  }
  for (var i = 1; i <= n; i++) {
    for (var j = 1; j <= m; j++) {
      dp[i][j] = math.min(
        math.min(dp[i - 1][j] + 1, dp[i][j - 1] + 1),
        dp[i - 1][j - 1] + sub(i - 1, j - 1),
      );
    }
  }
  final rev = <AlignedWord>[];
  var i = n, j = m;
  while (i > 0 || j > 0) {
    if (i > 0 && j > 0 && (dp[i][j] - (dp[i - 1][j - 1] + sub(i - 1, j - 1))).abs() < 1e-9) {
      rev.add(_compareWord(v[i - 1], i - 1, h[j - 1], transcriptHasMarks));
      i--;
      j--;
    } else if (i > 0 && (j == 0 || (dp[i][j] - (dp[i - 1][j] + 1)).abs() < 1e-9)) {
      rev.add(AlignedWord(
        kind: EventKind.omission,
        confidence: Confidence.high, // refined below
        verified: v[i - 1],
        verifiedIndex: i - 1,
      ));
      i--;
    } else {
      rev.add(AlignedWord(kind: EventKind.insertion, confidence: Confidence.medium, heard: h[j - 1]));
      j--;
    }
  }
  final out = rev.reversed.toList();
  return _classify(out, v);
}

AlignedWord _compareWord(String v, int vi, String h, bool transcriptHasMarks) {
  final b = unitsOf(h);
  var a = unitsOf(v);
  if (_bare(a) != _bare(b)) {
    // Dagger alif left out in plain spelling (ٱلرَّحۡمَٰنِ -> الرَّحْمَنِ).
    final alt = unitsOf(v, daggerAsAlif: false);
    if (_bare(alt) == _bare(b)) a = alt;
  }
  if (_bare(a) != _bare(b)) {
    // Different letters: mark the verified units that differ.
    final diffs = <int>[];
    for (var k = 0; k < a.length; k++) {
      if (k >= b.length || a[k].base != b[k].base) diffs.add(k);
    }
    return AlignedWord(
      kind: EventKind.substitution,
      confidence: Confidence.medium,
      verified: v,
      verifiedIndex: vi,
      heard: h,
      letterDiffs: diffs,
    );
  }
  if (!transcriptHasMarks) {
    return AlignedWord(kind: EventKind.ok, confidence: Confidence.high, verified: v, verifiedIndex: vi, heard: h);
  }
  final diffs = <int>[];
  for (var k = 0; k < a.length; k++) {
    // Only compare where the transcript actually wrote a mark: a missing mark
    // in the transcript is not evidence of a wrong vowel.
    // A shadda on the first letter comes from merging with the previous
    // word (idgham, e.g. لَّهُ); a transcript of the word alone omits it.
    final am = k == 0 ? a[k].marks.replaceAll('ّ', '') : a[k].marks;
    final bm = k == 0 ? b[k].marks.replaceAll('ّ', '') : b[k].marks;
    if (bm.isNotEmpty && am.isNotEmpty && am != bm) {
      diffs.add(k);
    }
  }
  if (diffs.isEmpty) {
    return AlignedWord(kind: EventKind.ok, confidence: Confidence.high, verified: v, verifiedIndex: vi, heard: h);
  }
  return AlignedWord(
    kind: EventKind.vowel,
    confidence: Confidence.low, // never shown as a mistake until evaluated
    verified: v,
    verifiedIndex: vi,
    heard: h,
    letterDiffs: diffs,
  );
}

List<AlignedWord> _classify(List<AlignedWord> a, List<String> v) {
  final out = <AlignedWord>[];
  for (var k = 0; k < a.length; k++) {
    final w = a[k];
    if (w.kind == EventKind.insertion) {
      // Repetition: the inserted word equals the verified word just before.
      final prev = out.lastWhere((x) => x.verified != null,
          orElse: () => const AlignedWord(kind: EventKind.ok, confidence: Confidence.low));
      // The aligner may match either copy, so also look at the next word.
      final next = a.skip(k + 1).firstWhere((x) => x.verified != null && x.kind != EventKind.omission,
          orElse: () => const AlignedWord(kind: EventKind.ok, confidence: Confidence.low));
      final same = [prev.verified, next.verified]
          .any((x) => x != null && letterSimilarity(x, w.heard!) >= 0.9);
      if (same) {
        out.add(AlignedWord(kind: EventKind.repetition, confidence: Confidence.medium, heard: w.heard));
        continue;
      }
      // Order: the inserted word is a verified word that was marked omitted
      // elsewhere.
      final missedElsewhere = a.any((x) =>
          x.kind == EventKind.omission && letterSimilarity(x.verified!, w.heard!) >= 0.9);
      if (missedElsewhere) {
        out.add(AlignedWord(kind: EventKind.order, confidence: Confidence.medium, heard: w.heard));
        continue;
      }
    }
    if (w.kind == EventKind.omission) {
      // Only "high" when the reciter clearly continued around the gap.
      final heardBefore = out.any((x) => x.kind == EventKind.ok);
      final heardAfter = a.skip(k + 1).any((x) => x.kind == EventKind.ok);
      final moved = a.any((x) =>
          x.kind == EventKind.insertion && letterSimilarity(w.verified!, x.heard!) >= 0.9);
      out.add(AlignedWord(
        kind: moved ? EventKind.order : EventKind.omission,
        confidence: moved
            ? Confidence.medium
            : (heardBefore && heardAfter ? Confidence.high : Confidence.low),
        verified: w.verified,
        verifiedIndex: w.verifiedIndex,
      ));
      continue;
    }
    out.add(w);
  }
  return out;
}

/// How far a (possibly partial) recitation has got: the number of verified
/// words, from the start, that are confirmed in order. Used to reveal the
/// text as the learner recites. Trailing words not yet said don't count as
/// omissions here.
int recitedPrefix(String verified, String partialHeard) {
  final v = _words(verified), h = _words(partialHeard);
  var vi = 0;
  for (final w in h) {
    // Look a little ahead so one skipped word doesn't freeze the reveal.
    for (var k = vi; k < math.min(vi + 3, v.length); k++) {
      if (letterSimilarity(v[k], w) >= 0.75) {
        vi = k + 1;
        break;
      }
    }
  }
  return vi;
}

/// Summary for the result screen. [assessed] excludes low-confidence words.
class RecitationSummary {
  const RecitationSummary(this.correct, this.assessed, this.problems, this.uncertain);
  final int correct;
  final int assessed;
  final int problems;
  final int uncertain;
  double get accuracy => assessed == 0 ? 0 : correct / assessed;
}

RecitationSummary summarise(List<AlignedWord> a) {
  var correct = 0, assessed = 0, problems = 0, uncertain = 0;
  for (final w in a) {
    if (w.confidence == Confidence.low) {
      if (w.verified != null) uncertain++;
      continue;
    }
    if (w.verified != null) assessed++;
    if (w.kind == EventKind.ok) {
      correct++;
    } else {
      problems++;
    }
  }
  return RecitationSummary(correct, assessed, problems, uncertain);
}
