import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/learning/track_stats.dart';

void main() {
  final today = DateTime(2026, 11, 28, 15);
  ItemRecord it(String k, String st, int iv, [int? dueIn]) => ItemRecord(
      contentKey: k, status: st, intervalDays: iv,
      dueDate: dueIn == null ? null : DateTime(2026, 11, 28).add(Duration(days: dueIn)));

  test('each track is counted on its own', () {
    final s = trackStats([
      it('q:1:1-7', 'review', 30, 10),
      it('q:2:1-5', 'learning', 1, 0),
      it('q:2:6-10', 'new', 0),
      it('h:nawawi:1', 'review', 8, 2),
      it('hm-1', 'lapsed', 1, -1),
    ], const [], today);
    final q = s.firstWhere((t) => t.track == 'quran');
    expect([q.total, q.retained, q.learning, q.notStarted, q.dueToday], [3, 1, 1, 1, 1]);
    final h = s.firstWhere((t) => t.track == 'hadith');
    expect(h.next7, [0, 1, 0, 0, 0, 0, 0]);
    final d = s.firstWhere((t) => t.track == 'dua');
    expect(d.dueToday, 1, reason: 'overdue counts as due today');
  });

  test('delayed recall uses only reviews after a gap of 7+ days, and needs 3', () {
    final few = trackStats(const [], const [ReviewRecord('hm-1', 4, 10), ReviewRecord('hm-2', 1, 9)], today);
    expect(few.firstWhere((t) => t.track == 'dua').delayedRecall, isNull);
    final s = trackStats(const [], const [
      ReviewRecord('hm-1', 4, 10),
      ReviewRecord('hm-2', 1, 9),
      ReviewRecord('hm-3', 5, 14),
      ReviewRecord('hm-4', 5, 1), // short gap: not a retention check
    ], today);
    expect(s.firstWhere((t) => t.track == 'dua').delayedRecall, closeTo(2 / 3, 1e-9));
  });
}
