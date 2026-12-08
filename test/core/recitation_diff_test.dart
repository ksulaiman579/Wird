import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/recitation/recitation_diff.dart';

void main() {
  // Verified text comes from the bundled Quran data, never typed here.
  final surah = jsonDecode(File('assets/data/quran/surah_001.json').readAsStringSync())
      as Map<String, dynamic>;
  final ayahs = (surah['ayahs'] as List).cast<Map<String, dynamic>>();
  final key = ayahs.first.keys.firstWhere((k) => k.toLowerCase().contains('arabic') || k == 'text');
  final ayah2 = ayahs[1][key] as String;

  test('an exact recitation without diacritics is all ok', () {
    final heard = normaliseArabic(ayah2);
    final d = diffRecitation(ayah2, heard);
    expect(d.every((w) => w.status == WordStatus.ok), isTrue, reason: '$d');
    expect(recitationScore(d), 1.0);
  });

  test('a skipped word is reported as missed, in its original form', () {
    final words = normaliseArabic(ayah2).split(' ');
    final heard = [...words]..removeAt(1);
    final d = diffRecitation(ayah2, heard.join(' '));
    final missed = d.where((w) => w.status == WordStatus.missed).toList();
    expect(missed, hasLength(1));
    expect(ayah2.contains(missed.single.text), isTrue);
    expect(recitationScore(d), lessThan(1.0));
  });

  test('an added word is reported as extra', () {
    final heard = '${normaliseArabic(ayah2)} ${normaliseArabic(ayahs[2][key] as String).split(' ').first}';
    final d = diffRecitation(ayah2, heard);
    expect(d.where((w) => w.status == WordStatus.extra), hasLength(1));
  });

  test('empty transcript means everything missed', () {
    final d = diffRecitation(ayah2, '');
    expect(d.every((w) => w.status == WordStatus.missed), isTrue);
    expect(recitationScore(d), 0);
  });
}
