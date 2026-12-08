/// Separate progress for each learning track (Quran, Hadith, Duas).
/// Pure Dart over plain records, so it is easy to test.
library;

import '../chunking/portion_planner.dart' show trackOfKey;

class ItemRecord {
  const ItemRecord({
    required this.contentKey,
    required this.status,
    required this.intervalDays,
    this.dueDate,
  });
  final String contentKey;
  final String status; // new | learning | review | lapsed
  final int intervalDays;
  final DateTime? dueDate;
}

class ReviewRecord {
  const ReviewRecord(this.contentKey, this.grade, this.intervalBefore);
  final String contentKey;
  final int grade; // 0..5
  final int intervalBefore;
}

class TrackStats {
  const TrackStats({
    required this.track,
    required this.total,
    required this.retained,
    required this.learning,
    required this.notStarted,
    required this.dueToday,
    required this.next7,
    required this.delayedRecall,
  });

  final String track;
  final int total;

  /// In long-term memory: a review interval of 21 days or more.
  final int retained;
  final int learning;
  final int notStarted;
  final int dueToday;

  /// Revisions due on each of the next 7 days (index 0 = tomorrow).
  final List<int> next7;

  /// Share of reviews after a gap of 7+ days graded "good" or better
  /// (grade >= 3). Null until there are at least 3 such reviews. This is the
  /// retention measure, not lesson completion.
  final double? delayedRecall;
}

List<TrackStats> trackStats(
  List<ItemRecord> items,
  List<ReviewRecord> reviews,
  DateTime today,
) {
  final day = DateTime(today.year, today.month, today.day);
  final out = <TrackStats>[];
  for (final track in const ['quran', 'hadith', 'dua']) {
    final mine = items.where((i) => trackOfKey(i.contentKey) == track).toList();
    final next7 = List<int>.filled(7, 0);
    var due = 0;
    for (final i in mine) {
      final d = i.dueDate;
      if (i.status == 'new' || d == null) continue;
      final dd = DateTime(d.year, d.month, d.day);
      final diff = dd.difference(day).inDays;
      if (diff <= 0) {
        due++;
      } else if (diff <= 7) {
        next7[diff - 1]++;
      }
    }
    final delayed = reviews
        .where((r) => trackOfKey(r.contentKey) == track && r.intervalBefore >= 7)
        .toList();
    out.add(TrackStats(
      track: track,
      total: mine.length,
      retained: mine.where((i) => i.status == 'review' && i.intervalDays >= 21).length,
      learning: mine
          .where((i) => i.status != 'new' && !(i.status == 'review' && i.intervalDays >= 21))
          .length,
      notStarted: mine.where((i) => i.status == 'new').length,
      dueToday: due,
      next7: next7,
      delayedRecall: delayed.length < 3
          ? null
          : delayed.where((r) => r.grade >= 3).length / delayed.length,
    ));
  }
  return out;
}
