import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/search/search_index.dart';
import 'package:wird/core/search/search_index_builder.dart';

import '../../test_helpers/file_asset_bundle.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SearchIndex index;
  setUpAll(() async {
    index = await buildSearchIndex(bundle: FileAssetBundle());
  });

  test('indexes every ayah and surah', () {
    int count(SearchKind k) => index.docs.where((d) => d.kind == k).length;
    expect(count(SearchKind.ayah), 6236);
    expect(count(SearchKind.surah), 114);
    expect(count(SearchKind.hadith), 42);
    expect(count(SearchKind.name), 99);
    expect(count(SearchKind.dua), greaterThan(200));
  });

  // Fixed queries with the expected top result (per-language list, 28.4).
  final expectations = <String, String>{
    'الله لا اله الا هو الحي القيوم': '/read?surah=2&ayah=255',
    'الفاتحه': '/quran/1',
    'قل هو الله احد': '/read?surah=112&ayah=1',
    'ikhlas': '/quran/112',
    'intentions': '/hadith/nawawi/1',
    'ar-rahman': '/quran/55',
    '2:255': '/read?surah=2&ayah=255',
  };

  for (final e in expectations.entries) {
    test('"${e.key}" → ${e.value}', () {
      final hits = index.search(e.key);
      expect(hits, isNotEmpty);
      expect(hits.take(3).map((h) => h.doc.route), contains(e.value));
    });
  }

  test('a search over everything is fast', () {
    final sw = Stopwatch()..start();
    for (var i = 0; i < 10; i++) {
      index.search('mercy');
    }
    // Generous bound for slow CI machines; typically a few ms per query.
    expect(sw.elapsedMilliseconds / 10, lessThan(200));
  });

  group('downloaded content (WQA-019)', () {
    late SearchIndex ur;
    setUpAll(() async {
      // A tiny Urdu translation pack (2:255 only) and one hadith pack.
      final surahs = {
        for (var s = 1; s <= 114; s++) '$s': <Map<String, String>>[],
      };
      surahs['2'] = [
        for (var a = 1; a <= 255; a++)
          {'translation': a == 255 ? 'خدا وہ معبود برحق ہے' : ''},
      ];
      ur = await buildSearchIndex(
        bundle: FileAssetBundle(),
        lang: 'ur',
        translationPack: '{"surahs": ${_json(surahs)}}',
        hadithPacks: {
          'tirmidhi':
              '{"chapters": {"41": {"title": "Knowledge", "hadith": ['
              '{"number": 2654, "arabic": "مَنْ طَلَبَ الْعِلْمَ", '
              '"translation": "Whoever seeks knowledge", '
              '"tr": {"ur": "جو شخص علم حاصل کرے"}}]}}}',
        },
        collectionNames: {'tirmidhi': 'جامع ترمذی'},
      );
    });

    test('the user translation is searched and shown', () {
      final hit = ur.search('معبود برحق').first;
      expect(hit.doc.route, '/read?surah=2&ayah=255');
      expect(hit.doc.text, contains('معبود'));
    });

    test('English stays searchable behind the user translation', () {
      expect(
        ur.search('Ever-Living').map((h) => h.doc.route),
        contains('/read?surah=2&ayah=255'),
      );
    });

    test('downloaded hadith are found in Urdu, Arabic and English', () {
      for (final q in ['علم حاصل', 'طلب العلم', 'seeks knowledge']) {
        // Nawawi 36 can also match now that its Urdu title is indexed.
        final hit = ur
            .search(q, kinds: {SearchKind.hadith})
            .firstWhere((h) => h.doc.route.startsWith('/hadith/collections/'));
        expect(hit.doc.route, '/hadith/collections/tirmidhi/41', reason: q);
        expect(hit.doc.title, 'جامع ترمذی 2654');
      }
    });

    test('dua and hadith results use the Urdu titles', () {
      final dua = ur.docs.firstWhere((d) => d.kind == SearchKind.dua);
      expect(dua.title, isNot(contains('supplications')));
      final h = ur.docs.firstWhere((d) => d.route == '/hadith/nawawi/1');
      expect(h.title, isNot('Actions Are Judged by Intentions'));
      expect(
        ur.search('Intentions').map((x) => x.doc.route),
        contains('/hadith/nawawi/1'),
        reason: 'English title stays searchable',
      );
    });

    test('surah titles use Arabic names in an Urdu UI', () {
      final d = ur.docs.firstWhere((d) => d.route == '/quran/1');
      expect(d.title, contains('الفاتحة'));
    });
  });
}

String _json(Object o) => const JsonEncoder().convert(o);
