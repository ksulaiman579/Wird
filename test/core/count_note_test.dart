import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/adhkar/count_note.dart';

void main() {
  test('Arabic, English and Bengali count notes are hidden', () {
    expect(withoutCountNotes('((حَسْبِيَ اللَّهُ)) (سَبْعَ مَرّاتٍ).', 7), '((حَسْبِيَ اللَّهُ))');
    expect(withoutCountNotes('He is the Lord. (Recite seven times in Arabic.)', 7), 'He is the Lord.');
    expect(withoutCountNotes('Praise (one hundred times)', 100), 'Praise');
    expect(withoutCountNotes('যথেষ্ট। (৭ বার)', 7), 'যথেষ্ট।');
    expect(withoutCountNotes('প্রশংসা (সকালবেলা ১০০ বার বলবে)', 100), 'প্রশংসা');
  });

  test('notes that say more than a count stay', () {
    const t = '(عشرَ مرَّات) (مرَّةً واحدةً عندَ الكَسَلِ).';
    expect(withoutCountNotes(t, 10), contains('الكَسَلِ'));
    expect(withoutCountNotes(t, 10), isNot(contains('عشر')));
  });

  test('dua text in brackets is never removed', () {
    const t = '(O Allah, You are my Lord, none has the right to be worshipped except You.)';
    expect(withoutCountNotes(t, 3), t);
  });

  test('nothing changes when there is no counter', () {
    const t = 'Dua (three times)';
    expect(withoutCountNotes(t, 1), t);
  });

  test('every morning/evening item keeps its words', () {
    final d = jsonDecode(File('assets/data/adhkar_morning_evening.json').readAsStringSync()) as Map;
    for (final x in [...d['morning'] as List, ...d['evening'] as List]) {
      final reps = x['repetitions'] as int;
      final a = x['arabic'] as String;
      final out = withoutCountNotes(a, reps);
      // Only short notes may disappear; the dua itself is never shortened by more.
      expect(a.length - out.length, lessThan(40), reason: x['id'] as String);
      expect(out.trim(), isNotEmpty);
    }
  });
}
