import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards the "ship locales are fully localized" invariant (the plan's
/// definition-of-done for localization). Fails if any shipped locale has a
/// user-facing English string that isn't in [allowVerbatim] — so a newly added
/// English key can't silently ship untranslated.
///
/// This is a regression FLOOR, not a quality check; the real quality gate is
/// the mandatory every-menu/every-locale walkthrough. Borderline entries in
/// the allowlist (e.g. quranMedinan) are flagged for that walkthrough.
void main() {
  // en is the template; ar+the 5 are the shipped display languages.
  const shipLocales = ['ar', 'ur', 'hi', 'bn', 'ml', 'fil'];

  // Intentionally identical to English: brand/Islamic proper nouns,
  // transliterations, pure-placeholder strings, and Tagalog loanwords.
  const allowVerbatim = <String>{
    'curJuzAmma', // proper name, same in Filipino (Stage 4 review)
    'lookFeelHaptics', 'lookFeelBlur', 'lookFeelAuto', 'lookFeelFluid', 'lookFeelClassic', 'lookFeelOff', 'lookFeelOn', // Filipino tech loanwords
    'commonJuzWord', 'recitationStop', 'tasbihGenericDhikr', 'nowPlayingSurahAyah', 'shababTitle', 'shababTopicAqeedah', 'shababTopicQuran', 'shababTopicHadith', // same words in Filipino
    // Filipino keeps these English loanwords (Gemini review 2026-11-20).
    'navHome', 'zakahCurrency', 'tasbihCustom', 'paletteMidnightEmerald', 'paletteTeal', 'palettePlum',
    'progressJuz', // "Juz" is the loanword in Filipino too
    'libDiscTafsir', 'libDiscHadith', 'libDiscDawah',
    // Book titles and hadith grade terms are kept as-is in Filipino.
    'hadithNameBukhari', 'hadithNameMuslim', 'hadithNameAbudawud',
    'hadithNameTirmidhi', 'hadithNameIbnmajah', 'hadithNameMalik',
    'gradeSahih', 'gradeHasan', 'gradeDaif', 'gradeMawdu',
    // Hijri month names are Arabic proper nouns, kept in Filipino.
    'hijriMonth1',
    'hijriMonth2',
    'hijriMonth3',
    'hijriMonth4',
    'hijriMonth5',
    'hijriMonth6',
    'hijriMonth7',
    'hijriMonth8',
    'hijriMonth9',
    'hijriMonth10',
    'hijriMonth11',
    'hijriMonth12',
    'hijriDate',
    'achievementProgress', 'alManhajTitle', 'appTitle',
    'commonJuzN', 'commonMinutesShort', 'commonSurahN', 'commonSurahWord',
    'durationHr', 'durationHrMin', 'durationMin', 'hadithCollectionNawawi',
    'hadithNumbered', 'navAlManhaj', 'navHadith', 'prayerAsr', 'prayerDhuhr',
    'prayerFajr', 'prayerIsha', 'prayerMaghrib',
    'progressHadith', 'qiblaTitle', 'quranMedinan', 'tasbihTitle',
    'themeAmoled', 'todayGreeting', 'todayGreetingNamed', 'zakahCatRikaz',
    'zakahRikazDue', 'zakahShort',
  };

  final en =
      jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
          as Map<String, dynamic>;
  final enStr = <String, String>{
    for (final e in en.entries)
      if (!e.key.startsWith('@') && e.value is String) e.key: e.value as String,
  };
  final hasWords = RegExp(r'[A-Za-z]{3,}'); // skip pure-symbol/number strings

  for (final loc in shipLocales) {
    test(
      '$loc: every user-facing string is translated (or intentionally verbatim)',
      () {
        final d =
            jsonDecode(File('lib/l10n/app_$loc.arb').readAsStringSync())
                as Map<String, dynamic>;
        final untranslated = <String>[];
        enStr.forEach((k, v) {
          if (allowVerbatim.contains(k)) return;
          if (hasWords.hasMatch(v) && d[k] == v) untranslated.add(k);
        });
        expect(
          untranslated,
          isEmpty,
          reason: '$loc still English for: $untranslated',
        );
      },
    );
  }
}
