import 'dart:convert';

import 'package:crypto/crypto.dart' show sha256;
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show compute;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../db/database.dart';
import '../prefs/app_language_provider.dart';
import 'content_source.dart';

const _cdnBase = 'https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/editions';

/// The major collections this app offers as downloadable packs — a fixed,
/// hardcoded set (unlike Quran translations, which are open-ended and gated
/// by `tool/editions_allowlist.json`). All are drawn from the graded
/// fawazahmed0/hadith-api source: each hadith carries the source's own
/// grader verdicts, which the reader surfaces as a visible authenticity
/// badge (M23.11 vetting). "Riyad as-Salihin" isn't in this source's
/// edition list at all (confirmed — see DATA_SOURCES.md). Musnad Ahmad and
/// Sunan ad-Dārimī are deliberately NOT offered: the only local corpus for
/// them (Resources CSVs) is Arabic-only and ungraded, so shipping them
/// would present narrations of unknown authenticity — a violation of the
/// "do not guess a grade" rule; they await a graded source.
const hadithCollections = <String, String>{
  'bukhari': 'Sahih al-Bukhari',
  'muslim': 'Sahih Muslim',
  'abudawud': 'Sunan Abu Dawud',
  'tirmidhi': 'Jami at-Tirmidhi',
  'nasai': 'Sunan an-Nasai',
  'ibnmajah': 'Sunan Ibn Majah',
  'malik': 'Muwatta Malik',
  'hadeethenc': 'Encyclopedia of Translated Prophetic Hadiths',
};

/// HadeethEnc (hadeethenc.com): authentic hadith with explanations, in every
/// app language. Built by tool/build_hadeethenc_pack.py from its free API
/// (free reuse with attribution) and served as one ready-made pack per
/// language from the Wird GitHub release 'hadeethenc-v1'.
const hadeethEncCollection = 'hadeethenc';
const _hadeethEncBase =
    'https://github.com/ksulaiman579/Wird/releases/download/hadeethenc-v1';
const _hadeethEncLangs = {'en', 'ur', 'hi', 'bn', 'ml', 'fil'};

const hadithCollectionDescriptions = <String, String>{
  'bukhari':
      'The most authentic book after the Quran, compiled by Imam Muhammad al-Bukhari.',
  'muslim':
      'The second most authentic Hadith collection, compiled by Imam Muslim ibn al-Hajjaj.',
  'abudawud':
      'Focuses primarily on legal Hadiths (Fiqh rulings), compiled by Abu Dawud as-Sijistani.',
  'tirmidhi':
      'Known for classifying Hadith grades (Sahih, Hasan, Da\'if), compiled by Imam at-Tirmidhi.',
  'nasai':
      'Known for stringent conditions for Hadith authenticity, compiled by Imam an-Nasa\'i.',
  'ibnmajah':
      'The sixth canonical Hadith collection, compiled by Ibn Majah al-Qazwini.',
  'malik':
      'One of the earliest legal and Hadith compilations by Imam Malik ibn Anas.',
  'hadeethenc':
      'Simplified explanations and clear translations of the authentic Prophetic hadiths.',
};

/// Hadith actually shown per collection — the source's entries minus the
/// empty ones it carries (checked against the real files, 2026-11-15).
const hadithCollectionCounts = <String, int>{
  'bukhari': 7580,
  'muslim': 7360,
  'abudawud': 5272,
  'tirmidhi': 3926,
  'nasai': 5679,
  'ibnmajah': 4340,
  'malik': 1829,
  'hadeethenc': 2328,
};

/// App languages the source also translates every collection into
/// (app code → source edition prefix). Others fall back to English.
const hadithExtraLanguages = <String, String>{'ur': 'urd', 'bn': 'ben'};

/// Chapter key used for hadith the source leaves outside any book.
const hadithUncategorizedKey = 'uncategorized';

class HadithPackValidationError implements Exception {
  HadithPackValidationError(this.message);
  final String message;

  @override
  String toString() => 'HadithPackValidationError: $message';
}

class HadithChapter {
  const HadithChapter({required this.number, required this.title, required this.count});
  final String number;
  final String title;
  final int count;
}

class HadithEntry {
  const HadithEntry({
    required this.number,
    required this.arabic,
    required this.translation,
    required this.grades,
    required this.sharh,
    this.translations = const {},
    this.refNumber,
  });
  final num number;

  /// The source's own second number ("arabicnumber") — for Sahih Muslim
  /// this is Fuad ʿAbd al-Bāqī's numbering, the one people cite (8.01 =
  /// hadith 8, first chain). Null when the source gives none (WQA-013).
  final num? refNumber;

  /// The commonly cited number (whole part of [refNumber]), or null.
  int? get citedNumber {
    final n = refNumber?.floor();
    return (n == null || n <= 0) ? null : n;
  }
  final String arabic;
  final String translation;
  final List<dynamic> grades;
  final String? sharh;

  /// Extra translations by app language code (e.g. 'ur', 'bn').
  final Map<String, String> translations;

  /// The translation to show for [languageCode]: that language when the
  /// pack has it, else English.
  String translationFor(String languageCode) {
    final t = translations[languageCode];
    return (t != null && t.isNotEmpty) ? t : translation;
  }

  /// "402" or "402.2" — the source numbers some narrations as sub-entries.
  String get numberLabel =>
      number == number.truncate() ? '${number.toInt()}' : '$number';
}

/// Downloads, validates, and stores a Hadith collection pack — same
/// approach as `TranslationPackService`: fetch the raw upstream Arabic +
/// English editions directly, re-validate their structural agreement
/// client-side, and store the processed result as JSON text in
/// `ContentPacks.data` (works identically native+web via Drift).
///
/// **Lazy-loading note:** the whole collection's JSON is stored as one
/// blob per pack (same as translation packs) rather than one row per
/// chapter — `ContentPacks` is keyed one row per pack, and a schema
/// change to normalize further wasn't worth it for what's still a single
/// few-MB text value SQLite handles natively. "Chapter-level lazy
/// loading" is implemented at the decode layer instead: the raw JSON is
/// only decoded once, on first chapter access, and the decoded chapters
/// map is cached — never decoded per-hadith, and never decoded at all
/// for a collection the user hasn't opened yet.
class HadithPackRepository {
  HadithPackRepository(
    this._db, {
    http.Client? client,
    String Function()? currentLanguage,
  })  : _client = client ?? http.Client(),
        _currentLanguage = currentLanguage ?? (() => 'en');

  final AppDatabase _db;
  final http.Client _client;
  final String Function() _currentLanguage;

  final Map<String, Map<String, dynamic>> _decodedCache = {};

  Stream<ContentPack?> watchPack(String collection) {
    final query = _db.select(_db.contentPacks)
      ..where((t) =>
          t.type.equals('hadithCollection') &
          t.editionOrCollection.equals(collection));
    return query.watchSingleOrNull();
  }

  Future<ContentPack?> _packRow(String collection) {
    return (_db.select(_db.contentPacks)
          ..where((t) =>
              t.type.equals('hadithCollection') &
              t.editionOrCollection.equals(collection)))
        .getSingleOrNull();
  }

  Future<void> downloadAndInstall(String collection) async {
    final name = hadithCollections[collection];
    if (name == null) {
      throw HadithPackValidationError('Unknown collection "$collection"');
    }
    await _upsertStatus(collection, status: 'downloading', progress: 0);

    if (collection == hadeethEncCollection) {
      return _installHadeethEnc();
    }

    try {
      // Supabase content bucket first, jsdelivr as fallback (Item 1.27).
      final arabic = await _fetchBody(ContentSource.candidates(
        bucketPath: 'hadith-packs/ara-$collection.min.json',
        cdnFallback: '$_cdnBase/ara-$collection.min.json',
      ));
      final english = await _fetchBody(ContentSource.candidates(
        bucketPath: 'hadith-packs/eng-$collection.min.json',
        cdnFallback: '$_cdnBase/eng-$collection.min.json',
      ));
      // The app's language too, when the source has it (Urdu, Bengali).
      // Optional: if it fails, the pack still installs with English.
      final extra = <String, String>{};
      final lang = _currentLanguage();
      final prefix = hadithExtraLanguages[lang];
      if (prefix != null) {
        try {
          extra[lang] = await _fetchBody(ContentSource.candidates(
            bucketPath: 'hadith-packs/$prefix-$collection.min.json',
            cdnFallback: '$_cdnBase/$prefix-$collection.min.json',
          ));
        } catch (_) {}
      }
      // Decoding and grouping ~20 MB of JSON froze the screen; run it off
      // the main thread.
      final pack = await _offThread(buildHadithPackJson, arabic.length, {
        'collection': collection,
        'name': name,
        'arabic': arabic,
        'english': english,
        'extra': extra,
      });
      final digest = sha256.convert(utf8.encode(pack)).toString();

      await _upsertStatus(
        collection,
        status: 'downloaded',
        progress: 1,
        data: pack,
        sha256: digest,
        installedAt: DateTime.now(),
      );
      _decodedCache.remove(collection);
      _langsCache.remove(collection);
    } catch (_) {
      // A failed retry keeps a previously installed copy usable.
      final hadCopy = (await _packRow(collection))?.data != null;
      await _upsertStatus(
        collection,
        status: hadCopy ? 'downloaded' : 'failed',
        progress: hadCopy ? 1 : 0,
      );
      rethrow;
    }
  }

  /// HadeethEnc comes ready-made: one pack per app language (English for
  /// any language it doesn't have), checked and stored as-is.
  Future<void> _installHadeethEnc() async {
    final lang = _currentLanguage();
    final file = _hadeethEncLangs.contains(lang) ? lang : 'en';
    try {
      final pack = await _fetchBody(
          ['$_hadeethEncBase/hadeethenc-$file.min.json']);
      final decoded = await _offThread(_decodeMap, pack.length, pack);
      final chapters = decoded['chapters'] as Map<String, dynamic>?;
      final count = chapters?.values.fold<int>(
              0, (n, c) => n + ((c as Map)['hadith'] as List).length) ??
          0;
      if (decoded['collection'] != hadeethEncCollection || count < 100) {
        throw HadithPackValidationError('HadeethEnc pack looks incomplete');
      }
      await _upsertStatus(
        hadeethEncCollection,
        status: 'downloaded',
        progress: 1,
        data: pack,
        sha256: sha256.convert(utf8.encode(pack)).toString(),
        installedAt: DateTime.now(),
      );
      _decodedCache.remove(hadeethEncCollection);
      _langsCache.remove(hadeethEncCollection);
    } catch (_) {
      final hadCopy = (await _packRow(hadeethEncCollection))?.data != null;
      await _upsertStatus(
        hadeethEncCollection,
        status: hadCopy ? 'downloaded' : 'failed',
        progress: hadCopy ? 1 : 0,
      );
      rethrow;
    }
  }

  /// Re-downloads installed packs that were grouped the old way (they put
  /// whole books under the wrong heading). Best-effort and quiet: a failed
  /// retry keeps the old copy, and it runs again next launch.
  Future<void> refreshOutdatedPacks() async {
    for (final collection in _regroupCollections) {
      try {
        final row = await _packRow(collection);
        final data = row?.data;
        if (row?.status != 'downloaded' || data == null) continue;
        if (data.contains('"grouping":$hadithGroupingVersion')) continue;
        await downloadAndInstall(collection);
      } catch (_) {}
    }
  }

  Future<void> removePack(String collection) async {
    await (_db.delete(_db.contentPacks)
          ..where((t) =>
              t.type.equals('hadithCollection') &
              t.editionOrCollection.equals(collection)))
        .go();
    _decodedCache.remove(collection);
    _langsCache.remove(collection);
  }

  Future<Map<String, dynamic>?> _decodedChapters(String collection) async {
    final cached = _decodedCache[collection];
    if (cached != null) return cached;

    final row = await _packRow(collection);
    if (row == null || row.status != 'downloaded' || row.data == null) {
      return null;
    }
    final decoded =
        await _offThread(_decodeMap, row.data!.length, row.data!);
    final chapters = decoded['chapters'] as Map<String, dynamic>;
    _decodedCache[collection] = chapters;
    _langsCache[collection] = [
      for (final l in (decoded['langs'] as List<dynamic>? ?? const ['en']))
        l as String,
    ];
    return chapters;
  }

  final Map<String, List<String>> _langsCache = {};

  /// Languages the installed pack carries a translation in ('en' always).
  Future<List<String>> packLanguages(String collection) async {
    await _decodedChapters(collection);
    return _langsCache[collection] ?? const ['en'];
  }

  /// Raw stored JSON of every downloaded collection, keyed by collection —
  /// used to make downloaded hadith searchable (audit WQA-019).
  Future<Map<String, String>> rawInstalledPacks() async {
    final rows = await (_db.select(_db.contentPacks)
          ..where((t) =>
              t.type.equals('hadithCollection') &
              t.status.equals('downloaded')))
        .get();
    return {
      for (final r in rows)
        if (r.data != null) r.editionOrCollection: r.data!,
    };
  }

  /// The chapter key holding hadith [number], or null if the pack isn't
  /// installed (used to open a bookmarked hadith in place).
  Future<String?> chapterOf(String collection, num number) async {
    final chapters = await _decodedChapters(collection);
    if (chapters == null) return null;
    for (final entry in chapters.entries) {
      final list = (entry.value as Map<String, dynamic>)['hadith'] as List;
      if (list.any((h) => (h as Map)['number'] == number)) return entry.key;
    }
    return null;
  }

  Future<List<HadithChapter>> chaptersFor(String collection) async {
    final chapters = await _decodedChapters(collection);
    if (chapters == null) return const [];

    final result = <HadithChapter>[];
    for (final entry in chapters.entries) {
      final value = entry.value as Map<String, dynamic>;
      final hadithList = value['hadith'] as List<dynamic>;
      result.add(HadithChapter(
        number: entry.key,
        title: value['title'] as String,
        count: hadithList.length,
      ));
    }
    return result;
  }

  Future<List<HadithEntry>> hadithInChapter(
    String collection,
    String chapterNumber,
  ) async {
    final chapters = await _decodedChapters(collection);
    final chapter = chapters?[chapterNumber] as Map<String, dynamic>?;
    if (chapter == null) return const [];

    final hadithList = chapter['hadith'] as List<dynamic>;
    return [
      for (final h in hadithList)
        HadithEntry(
          number: (h as Map<String, dynamic>)['number'] as num,
          arabic: h['arabic'] as String,
          translation: h['translation'] as String,
          grades: h['grades'] as List<dynamic>,
          sharh: h['sharh'] as String?,
          refNumber: h['ref'] as num?,
          translations: {
            for (final e in ((h['tr'] as Map<String, dynamic>?) ?? const {})
                .entries)
              e.key: e.value as String,
          },
        ),
    ];
  }

  /// Fetches the first [urls] candidate that returns 200 (Supabase mirror
  /// then CDN fallback — Item 1.27). Only the final candidate's failure
  /// propagates; earlier failures fall through to the next URL.
  Future<String> _fetchBody(List<String> urls) async {
    for (var i = 0; i < urls.length; i++) {
      final isLast = i == urls.length - 1;
      try {
        final response = await _client
            .get(Uri.parse(urls[i]))
            .timeout(const Duration(seconds: 60));
        if (response.statusCode != 200) {
          if (isLast) {
            throw HadithPackValidationError(
              'Download failed for ${urls[i]} (HTTP ${response.statusCode})',
            );
          }
          continue;
        }
        return utf8.decode(response.bodyBytes);
      } catch (_) {
        if (isLast) rethrow;
      }
    }
    throw HadithPackValidationError('No content source available');
  }

  Future<void> _upsertStatus(
    String collection, {
    required String status,
    required double progress,
    String? data,
    String? sha256,
    DateTime? installedAt,
  }) async {
    await _db.into(_db.contentPacks).insert(
          ContentPacksCompanion.insert(
            type: 'hadithCollection',
            languageOrCollection: collection,
            editionOrCollection: collection,
            status: Value(status),
            progress: Value(progress),
            data: Value(data),
            sha256: Value(sha256),
            installedAt: Value(installedAt),
          ),
          onConflict: DoUpdate(
            (old) => ContentPacksCompanion.custom(
              status: Constant(status),
              progress: Constant(progress),
              // Status-only updates (downloading / failed) leave the
              // installed copy alone — a failed re-download used to wipe it.
              data: data == null ? null : Constant(data),
              sha256: sha256 == null ? null : Constant(sha256),
              installedAt: installedAt == null ? null : Constant(installedAt),
            ),
            target: [_db.contentPacks.type, _db.contentPacks.editionOrCollection],
          ),
        );
  }
}

/// Runs [fn] in a background isolate for big inputs (a full collection is
/// 5-20 MB) and inline for small ones, which also keeps widget tests (fake
/// async, no real isolates) working.
Future<R> _offThread<A, R>(R Function(A) fn, int size, A arg) async =>
    size < 200000 ? fn(arg) : await compute(fn, arg);

Map<String, dynamic> _decodeMap(String raw) =>
    jsonDecode(raw) as Map<String, dynamic>;

/// Builds the stored pack JSON from the raw source files (runs in an
/// isolate via `compute`). `extra` maps app language code → raw edition.
String buildHadithPackJson(Map<String, Object> args) {
  final collection = args['collection'] as String;
  final arabic = _decodeMap(args['arabic'] as String);
  final english = _decodeMap(args['english'] as String);
  final extraRaw = args['extra'] as Map<String, String>;
  final extra = <String, Map<num, String>>{};
  extraRaw.forEach((lang, raw) {
    try {
      final hadiths = _decodeMap(raw)['hadiths'] as List<dynamic>;
      extra[lang] = {
        for (final h in hadiths)
          (h as Map<String, dynamic>)['hadithnumber'] as num:
              (h['text'] as String).trim(),
      };
    } catch (_) {
      // A malformed extra language is skipped; English still ships.
    }
  });
  final chapters = validateAndGroupHadith(arabic, english, collection);
  if (extra.isNotEmpty) {
    for (final chapter in chapters.values) {
      for (final h in (chapter as Map<String, dynamic>)['hadith']
          as List<Map<String, dynamic>>) {
        final tr = <String, String>{};
        extra.forEach((lang, byNum) {
          final t = byNum[h['number'] as num];
          if (t != null && t.isNotEmpty) tr[lang] = t;
        });
        if (tr.isNotEmpty) h['tr'] = tr;
      }
    }
  }
  return jsonEncode({
    'collection': collection,
    'name': args['name'],
    'langs': ['en', ...extra.keys],
    'grouping': hadithGroupingVersion,
    'chapters': chapters,
  });
}

/// Bumped when the way hadith are filed into books changes, so installed
/// packs built the old way get rebuilt (2 = narrowest range, WQA-004;
/// 3-4 = keeps the source's ʿAbd al-Bāqī number for Muslim, WQA-013).
const hadithGroupingVersion = 4;

/// Collections whose upstream ranges overlap, so packs built before
/// grouping version 2 have hadith under the wrong book.
const _regroupCollections = {'tirmidhi', 'ibnmajah', 'muslim'};

Map<String, dynamic> validateAndGroupHadith(
  Map<String, dynamic> arabic,
  Map<String, dynamic> english,
  String collection,
) {
  final arabicHadiths = arabic['hadiths'] as List<dynamic>;
  final englishHadiths = english['hadiths'] as List<dynamic>;

  final arabicByNum = <num, Map<String, dynamic>>{
    for (final h in arabicHadiths)
      (h as Map<String, dynamic>)['hadithnumber'] as num: h,
  };
  final englishByNum = <num, Map<String, dynamic>>{
    for (final h in englishHadiths)
      (h as Map<String, dynamic>)['hadithnumber'] as num: h,
  };

  if (!_sameNumberSet(arabicByNum.keys, englishByNum.keys)) {
    throw HadithPackValidationError(
      '$collection: Arabic/English hadith-number sets disagree',
    );
  }

  final metadata = english['metadata'] as Map<String, dynamic>;
  final sectionDetails = metadata['section_details'] as Map<String, dynamic>;
  final sections = metadata['sections'] as Map<String, dynamic>;

  final sectionRanges = <(int, int, String)>[];
  for (final entry in sectionDetails.entries) {
    final bounds = entry.value as Map<String, dynamic>;
    // Upstream metadata occasionally stores a bound as a float (e.g.
    // Tirmidhi's last section ends at 3956.x); `as int` would throw and
    // fail the whole download, so coerce via num. (U4)
    final first = (bounds['hadithnumber_first'] as num).toInt();
    final last = (bounds['hadithnumber_last'] as num).toInt();
    if (first == 0 && last == 0) continue;
    sectionRanges.add((first, last, entry.key));
  }

  // Some upstream ranges overlap: a book's end bound runs past later books
  // (Tirmidhi's Al-Qadar ends at 2298 though Al-Fitan starts at 2158).
  // Taking the first match filed 1,137 hadith under the wrong book and
  // emptied whole books; the narrowest matching range is the real book
  // (matches sunnah.com in every sampled case — audit WQA-004).
  String? sectionFor(num hadithNumber) {
    final base = hadithNumber.toInt();
    String? best;
    int? bestWidth;
    for (final (first, last, sectionNum) in sectionRanges) {
      if (base < first || base > last) continue;
      final width = last - first;
      if (bestWidth == null || width < bestWidth) {
        best = sectionNum;
        bestWidth = width;
      }
    }
    return best;
  }

  final chapters = <String, Map<String, dynamic>>{};
  final sortedNumbers = arabicByNum.keys.toList()
    ..sort((a, b) => a.compareTo(b));
  for (final n in sortedNumbers) {
    final arabicText = (arabicByNum[n]!['text'] as String).trim();
    final englishText = (englishByNum[n]!['text'] as String).trim();
    // The source carries some empty placeholder entries (203 in Muslim,
    // 86 in an-Nasa'i); they showed as blank cards and inflated counts.
    if (arabicText.isEmpty && englishText.isEmpty) continue;
    final sectionNum = sectionFor(n);
    final String key;
    final String title;
    if (sectionNum == null) {
      key = hadithUncategorizedKey;
      title = 'Other narrations';
    } else {
      key = sectionNum;
      title = sections[sectionNum] as String? ?? 'Section $sectionNum';
    }
    final chapter = chapters.putIfAbsent(
      key,
      () => {'title': title, 'hadith': <Map<String, dynamic>>[]},
    );
    (chapter['hadith'] as List<Map<String, dynamic>>).add({
      'number': n,
      'arabic': arabicText,
      'translation': englishText,
      'grades': englishByNum[n]!['grades'] ?? const [],
      'sharh': null,
      'ref': ?_refNumber(arabicByNum[n]!['arabicnumber']),
    });
  }
  return chapters;
}

/// The source's second number; the Arabic edition stores it as text
/// ("8.01"), others as a number.
num? _refNumber(Object? v) =>
    v is num ? v : (v is String ? num.tryParse(v.trim()) : null);

bool _sameNumberSet(Iterable<num> a, Iterable<num> b) {
  final setA = a.toSet();
  final setB = b.toSet();
  return setA.length == setB.length && setA.every(setB.contains);
}

final hadithPackRepositoryProvider = Provider<HadithPackRepository>((ref) {
  return HadithPackRepository(
    ref.watch(appDatabaseProvider),
    currentLanguage: () => ref.read(appLanguageProvider).value ?? 'en',
  );
});
