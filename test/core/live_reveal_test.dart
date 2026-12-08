import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/recitation/live_reveal.dart';

void main() {
  const fatihah7 =
      'صِرَٰطَ ٱلَّذِينَ أَنۡعَمۡتَ عَلَيۡهِمۡ غَيۡرِ ٱلۡمَغۡضُوبِ عَلَيۡهِمۡ وَلَا ٱلضَّآلِّينَ';

  group('advanceReveal', () {
    test('first chunk reveals the words heard', () {
      expect(advanceReveal(fatihah7, 0, 'صِرَاطَ الَّذِينَ أَنْعَمْتَ'), 3);
    });

    test('overlap words already revealed are not counted twice', () {
      // Chunk 2 repeats "أَنْعَمْتَ" from the 1 s overlap, then goes on.
      expect(advanceReveal(fatihah7, 3, 'أَنْعَمْتَ عَلَيْهِمْ غَيْرِ'), 5);
    });

    test('never moves backwards', () {
      expect(advanceReveal(fatihah7, 6, 'صِرَاطَ'), 6);
      expect(advanceReveal(fatihah7, 6, ''), 6);
    });

    test('one misheard word does not freeze the reveal', () {
      expect(advanceReveal(fatihah7, 4, 'غَيْرِ فِيهِ عَلَيْهِمْ وَلَا'), 8);
    });

    test('stops at the last word', () {
      expect(advanceReveal(fatihah7, 8, 'وَلَا الضَّالِّينَ آمِين'), 9);
    });
  });

  group('pauseCuts', () {
    Int16List tone(int seconds, {List<double> quietAt = const []}) {
      final s = Int16List(seconds * 16000);
      for (var i = 0; i < s.length; i++) {
        final t = i / 16000;
        final quiet = quietAt.any((q) => (t - q).abs() < 0.3);
        s[i] = quiet ? 0 : (i.isEven ? 8000 : -8000);
      }
      return s;
    }

    test('a short recording with no pause is not cut', () {
      expect(pauseCuts(tone(7)), [7 * 16000]);
    });

    test('cuts at the pauses and joins pieces up to 8 s', () {
      // Speech with breaths at 5, 11, 15 and 22 s.
      final s = tone(30, quietAt: [5, 11, 15, 22]);
      final cuts = pauseCuts(s);
      expect(cuts.last, s.length);
      var start = 0;
      for (final c in cuts) {
        expect((c - start) / 16000, lessThanOrEqualTo(8.5));
        start = c;
      }
      // Every cut but the end falls in a pause.
      for (final c in cuts.take(cuts.length - 1)) {
        expect([5, 11, 15, 22].any((q) => (c / 16000 - q).abs() < 0.3), isTrue);
      }
    });

    test('no piece shorter than 1 s', () {
      final s = tone(20, quietAt: [6, 12, 19.3]);
      var start = 0;
      for (final c in pauseCuts(s)) {
        expect(c - start, greaterThanOrEqualTo(16000));
        start = c;
      }
    });

    test('a long stretch with no pause is still cut under 25 s', () {
      final s = tone(60);
      var start = 0;
      for (final c in pauseCuts(s)) {
        expect((c - start) / 16000, lessThanOrEqualTo(25));
        start = c;
      }
    });
  });
}
