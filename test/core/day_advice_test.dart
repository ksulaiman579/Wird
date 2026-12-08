import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/chunking/portion_planner.dart';
import 'package:wird/core/learning/day_advice.dart';

void main() {
  final now = DateTime(2026, 11, 28);
  RecentResult r(String k, double a, [int daysAgo = 1]) =>
      RecentResult(k, a, now.subtract(Duration(days: daysAgo)));

  group('adviseDay', () {
    test('back after a break: welcome back and a lighter offer', () {
      final a = adviseDay(dueToday: 2, reviewsFitToday: 5, newAvailable: 3, daysSinceLastSession: 5, recent: const [], now: now);
      expect(a.reasons, contains(DayReason.welcomeBack));
      expect(a.suggestLighter, isTrue);
    });
    test('backlog: revision first', () {
      final a = adviseDay(dueToday: 20, reviewsFitToday: 8, newAvailable: 3, daysSinceLastSession: 1, recent: const [], now: now);
      expect(a.reasons, contains(DayReason.revisionFirst));
      expect(a.suggestLighter, isTrue);
    });
    test('weak recent recall: consolidate, and the repeatedly hard item is named', () {
      final a = adviseDay(dueToday: 2, reviewsFitToday: 5, newAvailable: 3, daysSinceLastSession: 1,
          recent: [r('q:2:1-5', 0.4), r('q:2:1-5', 0.5, 2), r('h:nawawi:1', 0.5)], now: now);
      expect(a.reasons, containsAll([DayReason.consolidate, DayReason.targetedPractice]));
      expect(a.hardestKey, 'q:2:1-5');
    });
    test('strong recall and nothing overdue: ready for new', () {
      final a = adviseDay(dueToday: 2, reviewsFitToday: 5, newAvailable: 3, daysSinceLastSession: 1,
          recent: [r('a', 0.9), r('b', 1.0), r('c', 0.9)], now: now);
      expect(a.reasons, [DayReason.readyForNew]);
      expect(a.suggestLighter, isFalse);
    });
    test('old results (> 14 days) are ignored', () {
      final a = adviseDay(dueToday: 2, reviewsFitToday: 5, newAvailable: 3, daysSinceLastSession: 1,
          recent: [r('a', 0.1, 30), r('a', 0.1, 31), r('a', 0.1, 32)], now: now);
      expect(a.reasons, isNot(contains(DayReason.consolidate)));
    });
    test('nothing due and nothing new: maintenance', () {
      final a = adviseDay(dueToday: 0, reviewsFitToday: 0, newAvailable: 0, daysSinceLastSession: 0, recent: const [], now: now);
      expect(a.reasons, [DayReason.maintenance]);
    });
  });

  group('per-track daily caps', () {
    PlannableItem n(String k, int i) => PlannableItem(contentKey: k, orderIndex: i, wordCount: 3);
    final pool = [
      n('q:1:1-3', 0), n('q:1:4-7', 1), n('h:nawawi:1', 2), n('h:nawawi:2', 3),
      n('hm-1', 4), n('hm-2', 5), n('hm-3', 6), n('hm-4', 7),
    ];
    test('caps limit each track independently (1 Quran, 1 Hadith, 3 Duas)', () {
      final p = planDailyPortion(dueItems: const [], availableNewItems: pool, dailyMinutes: 60,
          newCapsByTrack: {'quran': 1, 'hadith': 1, 'dua': 3});
      expect(p.newItems.map((i) => i.track).toList()..sort(), ['dua', 'dua', 'dua', 'hadith', 'quran']);
    });
    test('a cap of 0 pauses new learning in that track only', () {
      final p = planDailyPortion(dueItems: const [], availableNewItems: pool, dailyMinutes: 60,
          newCapsByTrack: {'quran': 0});
      expect(p.newItems.where((i) => i.track == 'quran'), isEmpty);
      expect(p.newItems, isNotEmpty);
    });
    test('caps never add work beyond the time budget', () {
      final p = planDailyPortion(dueItems: const [], availableNewItems: pool, dailyMinutes: 3,
          newCapsByTrack: {'quran': 5, 'hadith': 5, 'dua': 5});
      expect(p.newItems.length, lessThan(pool.length));
    });
    test('trackOfKey', () {
      expect(trackOfKey('q:2:255'), 'quran');
      expect(trackOfKey('h:nawawi:7'), 'hadith');
      expect(trackOfKey('hm-12'), 'dua');
    });
  });
}
