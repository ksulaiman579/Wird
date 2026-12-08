import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/content/models/quran_models.dart';
import '../../core/content/quran_repository.dart';

final quranMetaProvider = FutureProvider<QuranMeta>((ref) {
  return ref.watch(quranRepositoryProvider).loadMeta();
});

/// Surah name meanings per app language: number -> {lang: meaning}.
/// English is the meta's own `nameEnglish`.
final surahMeaningsProvider = FutureProvider<Map<String, Map<String, String>>>((
  ref,
) async {
  try {
    final raw =
        jsonDecode(
              await rootBundle.loadString(
                'assets/data/surah_meaning_l10n.json',
              ),
            )
            as Map<String, dynamic>;
    return {
      for (final e in raw.entries)
        e.key: (e.value as Map<String, dynamic>).cast<String, String>(),
    };
  } catch (_) {
    return const {};
  }
});

final surahProvider = FutureProvider.family<Surah, int>((ref, surahNumber) {
  return ref.watch(quranRepositoryProvider).loadSurah(surahNumber);
});
