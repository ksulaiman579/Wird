/// Display-only clean-up for downloaded hadith text (audit WQA-016).
///
/// The Urdu source writes honorifics as a proper Unicode sign (e.g. U+0613,
/// "raḍiya Allāhu ʿanhu") followed by a private-use code point (U+E002…)
/// that only its own font could draw. Any other font shows a box — or, with
/// Inter, an unrelated symbol. Private-use characters carry no standard
/// meaning, so they are dropped when the text is shown. The stored text is
/// never changed, and nothing is added.
library;

final _privateUse = RegExp('[-]');

String forDisplay(String text) =>
    text.contains(_privateUse) ? text.replaceAll(_privateUse, '') : text;
