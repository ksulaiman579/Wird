import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/content/models/dua_models.dart';

String _bare(String s) => s
    .replaceAll(RegExp('[ؐ-ًؚ-ٰٟۖ-ۭـ]'), '')
    .replaceAll(RegExp(r'\([^()]*?مر[^()]*?\)'), '')
    .replaceAll(RegExp('[^ء-ي]'), '');

void main() {
  final adhkar = AdhkarSet.fromJson(jsonDecode(
          File('assets/data/adhkar_morning_evening.json').readAsStringSync())
      as Map<String, dynamic>);

  test('Bengali translations are sourced, non-empty Bengali text', () {
    final all = [...adhkar.morning, ...adhkar.evening];
    final bn = all.where((d) => d.translations.containsKey('bn')).toList();
    expect(bn.length, greaterThanOrEqualTo(30));
    for (final d in bn) {
      expect(RegExp('[ঀ-৿]').hasMatch(d.translations['bn']!), isTrue,
          reason: d.id);
    }
  });

  test('an evening wording never borrows the morning translation', () {
    final morning = {for (final d in adhkar.morning) d.id: d};
    for (final d in adhkar.evening) {
      final m = morning[d.id];
      if (m == null || _bare(d.arabic) == _bare(m.arabic)) continue;
      // Different Arabic (evening form): no language may reuse the
      // morning text word for word.
      for (final lang in d.translations.keys) {
        expect(d.translations[lang], isNot(m.translations[lang]),
            reason: '${d.id} $lang');
      }
    }
  });

  test('other languages fall back to English', () {
    // Synthetic: every bundled language is filled for the real data now.
    final d = adhkar.morning.first.copyWith(translations: const {'bn': 'x'});
    expect(d.translationFor('ml'), d.translation);
    expect(d.isEnglishFallback('ml'), isTrue);
    expect(d.isEnglishFallback('en'), isFalse);
  });
}
