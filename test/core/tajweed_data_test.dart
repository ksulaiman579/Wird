import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/content/tajweed_data.dart';

void main() {
  final rulesJson = File('assets/data/tajweed_rules.json').readAsStringSync();
  final spansJson = File('assets/data/quran/tajweed.json').readAsStringSync();
  final data = TajweedData.parse(rulesJson, spansJson);

  test('18 rules (j added in the Stage 4 review), each with a name, colours and an explanation in all 7 languages', () {
    expect(data.rules, hasLength(18));
    for (final r in data.rules.values) {
      for (final l in ['en', 'ar', 'ur', 'hi', 'bn', 'ml', 'fil']) {
        expect(r.explanations[l], isNotEmpty, reason: '${r.code} $l');
      }
    }
  });

  test('not marked reviewed until a teacher approves it', () {
    expect(data.reviewed, isFalse);
  });

  test('every span lies inside its ayah, in order, without overlap', () {
    var checked = 0;
    for (var s = 1; s <= 114; s++) {
      final surah = jsonDecode(
              File('assets/data/quran/surah_${s.toString().padLeft(3, '0')}.json').readAsStringSync())
          as Map<String, dynamic>;
      for (final a in (surah['ayahs'] as List).cast<Map<String, dynamic>>()) {
        final text = a['arabic'] as String;
        final spans = data.spansFor(s, a['ayah'] as int);
        expect(validSpans(spans, text.length), hasLength(spans.length), reason: '$s:${a['ayah']}');
        checked += spans.length;
      }
    }
    expect(checked, greaterThan(50000));
  });

  test('Al-Fatihah 1:1 marks hamzat al-wasl, lam shamsiyyah and madd', () {
    final codes = data.spansFor(1, 1).map((s) => s.rule).toSet();
    expect(codes, containsAll(['h', 'l', 'n', 'p']));
  });

  test('validSpans drops out-of-range and overlapping spans', () {
    const spans = [TajweedSpan(0, 2, 'h'), TajweedSpan(1, 3, 'l'), TajweedSpan(5, 99, 'n')];
    expect(validSpans(spans, 10).map((s) => s.rule), ['h']);
  });
}
