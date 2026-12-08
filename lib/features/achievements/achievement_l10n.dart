import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/gamification/achievements.dart';

/// An achievement's title in the app language (the rule's own title is the
/// English fallback for any id not listed here).
String achievementTitle(AppLocalizations l, AchievementRule rule) {
  final id = rule.id;
  final n = id.contains('_') ? int.tryParse(id.split('_').last) : null;
  return switch (id) {
    'first_ayah' => l.achFirstAyah,
    'first_surah' => l.achFirstSurah,
    'early_bird' => l.achEarlyBird,
    'night_owl' => l.achNightOwl,
    'adhkar_7day' => l.achAdhkar7,
    'plan_complete' => l.achPlanComplete,
    _ when n != null && id.startsWith('juz_') => l.achJuz('$n'),
    _ when n != null && id.startsWith('hadith_') => l.achHadith('$n'),
    _ when n != null && id.startsWith('dua_') => l.achDuas('$n'),
    _ when n != null && id.startsWith('streak_') => l.achStreak('$n'),
    _ when n != null && id.startsWith('recall_') => l.achRecall('$n', _track(l, id)),
    _ => rule.title,
  };
}

/// An achievement's description in the app language.
String achievementDescription(AppLocalizations l, AchievementRule rule) {
  final id = rule.id;
  final n = id.contains('_') ? int.tryParse(id.split('_').last) : null;
  return switch (id) {
    'first_ayah' => l.achDescFirstAyah,
    'first_surah' => l.achDescFirstSurah,
    'early_bird' => l.achDescEarlyBird,
    'night_owl' => l.achDescNightOwl,
    'adhkar_7day' => l.achDescAdhkar7,
    'plan_complete' => l.achDescPlanComplete,
    _ when n != null && id.startsWith('juz_') => l.achDescJuz('$n'),
    _ when n != null && id.startsWith('hadith_') => l.achDescHadith('$n'),
    _ when n != null && id.startsWith('dua_') => l.achDescDuas('$n'),
    _ when n != null && id.startsWith('streak_') => l.achDescStreak('$n'),
    _ when n != null && id.startsWith('recall_') => l.achDescRecall('$n', _track(l, id)),
    _ => rule.description,
  };
}

String _track(AppLocalizations l, String id) => switch (id.split('_')[1]) {
      'hadith' => l.navHadith,
      'dua' => l.navDuas,
      _ => l.navQuran,
    };
