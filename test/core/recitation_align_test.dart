import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/recitation/recitation_align.dart';

// Al-Fatihah 1:2 and 1:5, as in the app's Uthmani text.
const v2 = 'ٱلۡحَمۡدُ لِلَّهِ رَبِّ ٱلۡعَٰلَمِينَ';
const v5 = 'إِيَّاكَ نَعۡبُدُ وَإِيَّاكَ نَسۡتَعِينُ';

List<EventKind> kinds(List<AlignedWord> a) => [for (final w in a) w.kind];

void main() {
  test('units keep letter + marks, ignore Quranic annotation signs', () {
    final u = unitsOf('لِلَّهِ');
    expect(u.map((x) => x.base).join(), 'لله');
    expect(u[1].marks, contains('ّ')); // shadda on the second lam
  });

  test('exact recitation with plain-script transcript is all ok', () {
    final a = alignRecitation(v2, 'الحمد لله رب العالمين');
    expect(kinds(a), everyElement(EventKind.ok));
    expect(summarise(a).accuracy, 1.0);
  });

  test('a missing middle word is a high-confidence omission', () {
    final a = alignRecitation(v5, 'اياك نعبد نستعين');
    final om = a.where((w) => w.kind == EventKind.omission).toList();
    expect(om, hasLength(1));
    expect(om.single.verifiedIndex, 2);
    expect(om.single.confidence, Confidence.high);
  });

  test('a word with different letters is a substitution, not missed+extra', () {
    final a = alignRecitation(v2, 'الحمد لله رب العالمون');
    expect(kinds(a), [EventKind.ok, EventKind.ok, EventKind.ok, EventKind.substitution]);
    expect(a.last.confidence, Confidence.medium);
    expect(a.last.letterDiffs, isNotEmpty);
  });

  test('repeating the previous word is a repetition', () {
    final a = alignRecitation(v2, 'الحمد لله لله رب العالمين');
    expect(kinds(a), contains(EventKind.repetition));
    expect(kinds(a), isNot(contains(EventKind.omission)));
  });

  test('swapped words are reported as order errors', () {
    final a = alignRecitation(v5, 'نعبد اياك واياك نستعين');
    expect(kinds(a), contains(EventKind.order));
  });

  test('vowel difference only flagged when the transcript has marks, and only as low confidence', () {
    // fatha instead of damma on the dal of نَعۡبُدُ
    final a = alignRecitation(v5, 'إِيَّاكَ نَعۡبُدَ وَإِيَّاكَ نَسۡتَعِينُ');
    final vw = a.where((w) => w.kind == EventKind.vowel).toList();
    expect(vw, hasLength(1));
    expect(vw.single.confidence, Confidence.low);
    expect(summarise(a).problems, 0, reason: 'low confidence is never counted as a mistake');
    expect(summarise(a).uncertain, 1);
  });

  test('missing marks in the transcript are not vowel errors', () {
    final a = alignRecitation(v5, 'إياك نعبد وإياك نستعين');
    expect(kinds(a), everyElement(EventKind.ok));
  });

  test('stopping early: trailing words are low-confidence, not accused', () {
    final a = alignRecitation(v2, 'الحمد لله');
    final om = a.where((w) => w.kind == EventKind.omission);
    expect(om, isNotEmpty);
    expect(om.every((w) => w.confidence == Confidence.low), isTrue);
  });

  test('recitedPrefix advances with partial transcripts', () {
    expect(recitedPrefix(v2, ''), 0);
    expect(recitedPrefix(v2, 'الحمد'), 1);
    expect(recitedPrefix(v2, 'الحمد لله رب'), 3);
    expect(recitedPrefix(v2, 'الحمد رب'), 3, reason: 'one skipped word does not freeze the reveal');
  });

  test('ayah-number glyphs in the verified text are ignored', () {
    final a = alignRecitation('$v2 ۝٢', 'الحمد لله رب العالمين');
    expect(kinds(a), everyElement(EventKind.ok));
  });

  group('Uthmani vs plain spelling (reciter eval 2026-12-05)', () {
    // Each pair: Uthmani text, and what the model writes for a correct
    // recitation. None of these may be flagged.
    const pairs = {
      'بِسۡمِ ٱللَّهِ ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ': 'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
      'إِلَّا ٱلَّذِينَ ءَامَنُواْ وَعَمِلُواْ ٱلصَّٰلِحَٰتِ وَتَوَاصَوۡاْ بِٱلۡحَقِّ وَتَوَاصَوۡاْ بِٱلصَّبۡرِ':
          'إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ',
      'وَلَمۡ يَكُن لَّهُۥ كُفُوًا أَحَدُۢ': 'وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
      'مَٰلِكِ يَوۡمِ ٱلدِّينِ': 'مَالِكِ يَوْمِ الدِّينِ',
    };
    pairs.forEach((verified, heard) {
      test(heard, () {
        final problems = alignRecitation(verified, heard).where((w) => w.isProblem);
        expect(problems, isEmpty);
      });
    });

    test('a real wrong word is still caught', () {
      final w = alignRecitation('فَصَلِّ لِرَبِّكَ وَٱنۡحَرۡ', 'فَصَلِّ لِرَبِّكَ وَالْحَرْبِ');
      expect(w.where((x) => x.kind == EventKind.substitution), isNotEmpty);
    });
  });
}
