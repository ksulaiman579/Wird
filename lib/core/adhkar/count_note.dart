/// Hides "(three times)"-style notes in a dhikr's text when the reader's tap
/// counter already shows the count. Only display text changes; the stored
/// (sourced) text is untouched. Notes that say more than a count, such as
/// "(once when feeling lazy)", are kept.
library;

final _diacritics = RegExp('[ً-ٰٟـ]');

const _arCounts = r'(ثلاث|ثلاثا|سبع|أربع|اربع|عشر|مائة|مئة|ماية)';
final _arNote = RegExp('^\\s*$_arCounts\\s*(مرات|مرة|مرار)?\\s*(في اليوم|إذا أصبح|اذا اصبح|إذا أمسى)?\\s*\$');
final _enNote = RegExp(
  r'^\s*(recite\s+)?(one hundred|a hundred|three|four|seven|ten|\d+)\s+times(\s+in arabic|\s+every day|\s+a day)?\.?\s*$',
  caseSensitive: false,
);
final _bnNote = RegExp(r'^\s*(সকালবেলা\s+|প্রতি\s*দিন\s+)?[০-৯0-9]+\s*বার(\s+বলবে)?\s*$');
final _group = RegExp(r'\s*\(([^()]*)\)\s*\.?');

bool _isCountNote(String inner) {
  final bare = inner.replaceAll(_diacritics, '');
  return _arNote.hasMatch(bare) || _enNote.hasMatch(inner) || _bnNote.hasMatch(inner);
}

/// [text] with pure count notes removed. Returns [text] unchanged when
/// [repetitions] is 1 or less (no counter is shown, so the note is useful).
String withoutCountNotes(String text, int repetitions) {
  if (repetitions <= 1) return text;
  final out = text.replaceAllMapped(_group, (m) => _isCountNote(m.group(1)!) ? ' ' : m.group(0)!);
  return out.replaceAll(RegExp(r'\s{2,}'), ' ').trim();
}
