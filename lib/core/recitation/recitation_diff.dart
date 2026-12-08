/// Word-by-word comparison of a recited transcript with the verified ayah
/// text. Pure Dart. The verified text is never changed; it is only
/// normalised (diacritics and letter variants removed) for matching.
library;

enum WordStatus { ok, missed, extra }

class DiffWord {
  const DiffWord(this.text, this.status);

  /// For [WordStatus.ok] / [WordStatus.missed]: the original verified word.
  /// For [WordStatus.extra]: the transcribed word that isn't in the text.
  final String text;
  final WordStatus status;

  @override
  String toString() => '${status.name}:$text';
}

final _marks = RegExp('[ؐ-ًؚ-ٰٟۖ-ۭـ]');
final _nonLetters = RegExp('[^ء-يٱ ]');

/// Arabic text reduced to bare letters for matching: no harakat, no Quranic
/// annotation marks, no tatweel; alef/ya/ta-marbuta/hamza variants unified.
String normaliseArabic(String s) {
  var t = s.replaceAll(_marks, '');
  t = t
      .replaceAll(RegExp('[آأإٱ]'), 'ا')
      .replaceAll('ى', 'ي')
      .replaceAll('ة', 'ه')
      .replaceAll(RegExp('[ؤئ]'), 'ء');
  t = t.replaceAll(_nonLetters, ' ');
  return t.replaceAll(RegExp(r'\s+'), ' ').trim();
}

List<String> _words(String s) =>
    s.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

/// Compares [heard] (model transcript) with [verified] (the ayah text) word
/// by word using a longest-common-subsequence alignment.
List<DiffWord> diffRecitation(String verified, String heard) {
  final orig = _words(verified);
  final a = [for (final w in orig) normaliseArabic(w)];
  final b = [for (final w in _words(normaliseArabic(heard))) w];
  final n = a.length, m = b.length;
  final dp = List.generate(n + 1, (_) => List<int>.filled(m + 1, 0));
  for (var i = n - 1; i >= 0; i--) {
    for (var j = m - 1; j >= 0; j--) {
      dp[i][j] = a[i].isNotEmpty && a[i] == b[j]
          ? dp[i + 1][j + 1] + 1
          : (dp[i + 1][j] >= dp[i][j + 1] ? dp[i + 1][j] : dp[i][j + 1]);
    }
  }
  final out = <DiffWord>[];
  var i = 0, j = 0;
  while (i < n && j < m) {
    if (a[i].isEmpty) {
      i++; // a pause/verse mark on its own — nothing to recite
    } else if (a[i] == b[j]) {
      out.add(DiffWord(orig[i], WordStatus.ok));
      i++;
      j++;
    } else if (dp[i + 1][j] >= dp[i][j + 1]) {
      out.add(DiffWord(orig[i], WordStatus.missed));
      i++;
    } else {
      out.add(DiffWord(b[j], WordStatus.extra));
      j++;
    }
  }
  for (; i < n; i++) {
    if (a[i].isNotEmpty) out.add(DiffWord(orig[i], WordStatus.missed));
  }
  for (; j < m; j++) {
    out.add(DiffWord(b[j], WordStatus.extra));
  }
  return out;
}

/// Share of verified words that were heard (0..1).
double recitationScore(List<DiffWord> diff) {
  final total = diff.where((d) => d.status != WordStatus.extra).length;
  if (total == 0) return 0;
  return diff.where((d) => d.status == WordStatus.ok).length / total;
}
