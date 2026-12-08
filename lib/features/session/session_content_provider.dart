import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/chunking/ayah_grouper.dart' show parseQuranContentKey;
import '../../core/content/dua_repository.dart';
import '../../core/content/hadith_repository.dart';
import '../../core/content/models/dua_models.dart';
import '../../core/content/quran_repository.dart';
import '../../core/content/translation_pack_service.dart';
import '../../core/prefs/app_language_provider.dart';
import '../hadith/hadith_providers.dart' show nawawiTitlesProvider;

/// Display-ready content for one session queue entry, keyed by the item's
/// (contentType, contentKey) so quran/hadith/dua all render through the
/// same new-material and review flows. [arabicSegments] has one entry per
/// ayah for a Quran group (enabling per-ayah fading and chain recall), or a
/// single entry for a hadith/dua.
class SessionItemContent {
  const SessionItemContent({
    required this.title,
    required this.arabicSegments,
    required this.translationSegments,
    this.transliterationSegments = const [],
    this.meaningNote,
    this.distractorWordPool = const [],
    this.ayahNumbers = const [],
  });

  final String title;
  final List<String> arabicSegments;
  final List<String> translationSegments;

  /// Per-segment transliteration (Quran items only; empty for hadith/dua
  /// whose bundled data has none). Shown in the memorization Listen step
  /// when the user enables it (M22.4).
  final List<String> transliterationSegments;

  /// Hadith summary or dua reference — shown once during the meaning step.
  final String? meaningNote;

  /// Words from elsewhere in the same surah (Quran items only), for M6.4's
  /// micro-exercises to draw wrong-answer choices from. Empty for
  /// hadith/dua, which have no comparable surrounding word pool.
  final List<String> distractorWordPool;

  /// Ayah numbers corresponding to each segment in [arabicSegments] for Quran items.
  final List<int> ayahNumbers;
}

final sessionItemContentProvider =
    FutureProvider.family<SessionItemContent, (String, String)>((
      ref,
      key,
    ) async {
      final (contentType, contentKey) = key;
      switch (contentType) {
        case 'quran':
          return _loadQuranContent(ref, contentKey);
        case 'hadith':
          return _loadHadithContent(ref, contentKey);
        case 'dua':
          return _loadDuaContent(ref, contentKey);
        default:
          throw ArgumentError('unknown contentType: $contentType');
      }
    });

Future<SessionItemContent> _loadQuranContent(Ref ref, String contentKey) async {
  // Watched before any await so the title follows a language change.
  final lang = ref.watch(appLanguageProvider).value ?? 'en';
  final parsed = parseQuranContentKey(contentKey);
  if (parsed == null) {
    throw StateError('Unreadable Quran item "$contentKey"');
  }
  final surahNumber = parsed.surah;
  final startAyah = parsed.startAyah;
  final endAyah = parsed.endAyah;

  final quranRepo = ref.read(quranRepositoryProvider);
  final meta = await quranRepo.loadMeta();
  final surahMeta = meta.surahs.firstWhere((s) => s.number == surahNumber);
  final surah = await quranRepo.loadSurah(surahNumber);
  final ayahs =
      surah.ayahs
          .where((a) => a.ayah >= startAyah && a.ayah <= endAyah)
          .toList()
        ..sort((a, b) => a.ayah.compareTo(b.ayah));

  final distractorWordPool = [
    for (final a in surah.ayahs)
      if (a.ayah < startAyah || a.ayah > endAyah)
        ...a.arabic.split(RegExp(r'\s+')).where((w) => w.isNotEmpty),
  ];

  // Arabic-script UI shows the Arabic surah name, others the transliteration.
  final surahName = (lang == 'ar' || lang == 'ur')
      ? surahMeta.nameArabic
      : surahMeta.nameTransliterated;

  return SessionItemContent(
    title:
        '$surahName '
        '$startAyah${endAyah != startAyah ? '-$endAyah' : ''}',
    arabicSegments: [for (final a in ayahs) a.arabic],
    translationSegments: await _translationsFor(ref, lang, surahNumber, ayahs),
    transliterationSegments: [for (final a in ayahs) a.transliteration],
    distractorWordPool: distractorWordPool,
    ayahNumbers: [for (final a in ayahs) a.ayah],
  );
}

Future<SessionItemContent> _loadHadithContent(
  Ref ref,
  String contentKey,
) async {
  final lang = ref.watch(appLanguageProvider).value ?? 'en';
  // Format: h:<collection>:<n>, e.g. h:nawawi:1. Only the Nawawi 42 is
  // wired into SRS today (M13.5 wires the new downloadable collections
  // into the reader, not the review queue).
  final rest = contentKey.substring('h:'.length);
  final collection = rest.substring(0, rest.indexOf(':'));
  final id = int.parse(rest.substring(collection.length + 1));
  if (collection != 'nawawi') {
    throw UnimplementedError(
      'SRS review for hadith collection "$collection" not yet supported',
    );
  }
  final hadith = await ref.read(hadithRepositoryProvider).loadById(id);

  // Chapter title in the app language where the bundled titles have it.
  final titles = await ref.read(nawawiTitlesProvider.future);
  final title = titles['${hadith.id}']?[lang] ?? hadith.titleEnglish;

  return SessionItemContent(
    title: '${hadith.id}. $title',
    arabicSegments: [hadith.arabic],
    translationSegments: [hadith.translation],
    meaningNote: hadith.summary,
  );
}

Future<SessionItemContent> _loadDuaContent(Ref ref, String contentKey) async {
  final lang = ref.watch(appLanguageProvider).value ?? 'en';
  final id = contentKey.substring('d:'.length);
  final duaRepo = ref.read(duaRepositoryProvider);

  final adhkar = await duaRepo.loadAdhkar();
  var dua = _findDua([...adhkar.morning, ...adhkar.evening], id);

  if (dua == null) {
    final categories = await duaRepo.loadCategories();
    for (final category in categories.categories) {
      dua = _findDua(category.duas, id);
      if (dua != null) break;
    }
  }

  final found = dua;
  if (found == null) {
    // The dua was removed or renamed in the bundled data since it was added
    // to the plan — fail this item with a clear message, not a null crash.
    throw StateError('Dua "$contentKey" is no longer in the app data');
  }
  return SessionItemContent(
    title: found.reference,
    arabicSegments: [found.arabic],
    translationSegments: [found.translationFor(lang)],
    meaningNote: found.reference,
  );
}

Dua? _findDua(Iterable<Dua> duas, String id) {
  for (final d in duas) {
    if (d.id == id) return d;
  }
  return null;
}

/// The meaning step in the learner's language: an installed translation
/// pack for the app language if there is one, otherwise the bundled
/// English (audit D4, 2026-11-27).
Future<List<String>> _translationsFor(
  Ref ref,
  String lang,
  int surah,
  List<dynamic> ayahs,
) async {
  final english = [for (final a in ayahs) a.translation as String];
  if (lang == 'en') return english;
  const iso3 = {
    'hi': 'hin',
    'ml': 'mal',
    'ur': 'urd',
    'bn': 'ben',
    'ar': 'ara',
    'fil': 'fil',
  };
  try {
    final svc = ref.read(translationPackServiceProvider);
    final allow = await svc.loadAllowlist();
    final installed = await svc.installedEditionIds();
    final ed = allow.editions
        .where(
          (e) =>
              installed.contains(e.id) &&
              (e.languageCode == lang || e.languageCode == iso3[lang]),
        )
        .firstOrNull;
    if (ed == null) return english;
    final out = <String>[];
    for (var i = 0; i < ayahs.length; i++) {
      final t = await svc.extraTranslationFor(
        editionId: ed.id,
        surah: surah,
        ayah: ayahs[i].ayah as int,
      );
      out.add((t == null || t.isEmpty) ? english[i] : t);
    }
    return out;
  } catch (_) {
    return english;
  }
}
