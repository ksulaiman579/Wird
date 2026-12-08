/// Why today's plan looks the way it does, from the learner's own data.
/// Pure Dart. The advice only explains and suggests; it never changes the
/// user's programme or targets by itself (brief v4 §5.2).
library;

enum DayReason {
  /// More than a day's worth of revision is waiting: revision first.
  revisionFirst,

  /// Recent recall has been weak: fewer new items until it settles.
  consolidate,

  /// Back after a break: a lighter restart, no guilt.
  welcomeBack,

  /// Recall has been strong and nothing is overdue: ready for new material.
  readyForNew,

  /// An item keeps being hard: it comes back sooner, in smaller parts.
  targetedPractice,

  /// Nothing due and no new items left: maintenance only.
  maintenance,
}

class DayAdvice {
  const DayAdvice(this.reasons, {this.suggestLighter = false, this.hardestKey});
  final List<DayReason> reasons;

  /// Offer (not apply) a shorter session today.
  final bool suggestLighter;

  /// The item that most needs targeted work, if any.
  final String? hardestKey;
}

/// One recent practice result.
class RecentResult {
  const RecentResult(this.contentKey, this.accuracy, this.at);
  final String contentKey;
  final double accuracy; // 0..1
  final DateTime at;
}

DayAdvice adviseDay({
  required int dueToday,
  required int reviewsFitToday,
  required int newAvailable,
  required int daysSinceLastSession,
  required List<RecentResult> recent,
  required DateTime now,
}) {
  final reasons = <DayReason>[];
  var lighter = false;

  if (daysSinceLastSession >= 3) {
    reasons.add(DayReason.welcomeBack);
    lighter = true;
  }
  if (dueToday > reviewsFitToday && reviewsFitToday > 0) {
    reasons.add(DayReason.revisionFirst);
    if (dueToday > reviewsFitToday * 2) lighter = true;
  }

  final window = recent.where((r) => now.difference(r.at).inDays <= 14).toList();
  final avg = window.isEmpty
      ? null
      : window.map((r) => r.accuracy).reduce((a, b) => a + b) / window.length;
  if (avg != null && window.length >= 3 && avg < 0.6) {
    reasons.add(DayReason.consolidate);
  }

  // The item with the most weak attempts (accuracy < 0.6) in the window.
  final weak = <String, int>{};
  for (final r in window.where((r) => r.accuracy < 0.6)) {
    weak[r.contentKey] = (weak[r.contentKey] ?? 0) + 1;
  }
  String? hardest;
  if (weak.isNotEmpty) {
    final top = weak.entries.reduce((a, b) => a.value >= b.value ? a : b);
    if (top.value >= 2) {
      hardest = top.key;
      reasons.add(DayReason.targetedPractice);
    }
  }

  if (reasons.isEmpty) {
    if (dueToday == 0 && newAvailable == 0) {
      reasons.add(DayReason.maintenance);
    } else if (avg != null && avg >= 0.85 && dueToday <= reviewsFitToday) {
      reasons.add(DayReason.readyForNew);
    }
  }
  return DayAdvice(reasons, suggestLighter: lighter, hardestKey: hardest);
}
