import 'package:drift/drift.dart' show innerJoin;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/db/database.dart';
import '../../core/learning/track_stats.dart';
import '../../shared/glass/glass.dart';

/// Per-track trackers: Quran, Hadith and Duas each get their own counts,
/// revision calendar and long-term recall, never merged into one number.
final trackStatsProvider = FutureProvider.autoDispose<List<TrackStats>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final items = await db.select(db.srsItems).get();
  {
    final logs = await db.select(db.reviewLogs).join([
      innerJoin(db.srsItems, db.srsItems.id.equalsExp(db.reviewLogs.itemId)),
    ]).get();
    return trackStats(
      [
        for (final i in items)
          ItemRecord(
            contentKey: i.contentKey,
            status: i.status,
            intervalDays: i.intervalDays,
            dueDate: i.dueDate,
          ),
      ],
      [
        for (final r in logs)
          ReviewRecord(
            r.readTable(db.srsItems).contentKey,
            r.readTable(db.reviewLogs).grade,
            r.readTable(db.reviewLogs).intervalBefore,
          ),
      ],
      DateTime.now(),
    );
  }
});

class TrackCards extends ConsumerWidget {
  const TrackCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final stats = ref.watch(trackStatsProvider).value;
    if (stats == null) return const SizedBox.shrink();
    final shown = stats.where((s) => s.total > 0).toList();
    if (shown.isEmpty) return const SizedBox.shrink();
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    String name(String tr) => switch (tr) {
          'quran' => l.navQuran,
          'hadith' => l.navHadith,
          _ => l.navDuas,
        };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 8),
          child: Text(l.trackSection, style: t.titleMedium),
        ),
        for (final s in shown)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              enableBlur: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name(s.track), style: t.titleSmall),
                  const SizedBox(height: 8),
                  Row(children: [
                    _Num(l.trackMastered, s.retained, scheme.primary),
                    _Num(l.trackLearning, s.learning, scheme.tertiary),
                    _Num(l.trackNotStarted, s.notStarted, scheme.outline),
                    _Num(l.trackDueToday, s.dueToday, scheme.error),
                  ]),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      minHeight: 6,
                      value: s.total == 0 ? 0 : s.retained / s.total,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.delayedRecall == null
                        ? l.trackRetentionNone
                        : l.trackRetention((s.delayedRecall! * 100).round()),
                    style: t.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(l.trackNext7, style: t.labelSmall),
                  const SizedBox(height: 4),
                  Semantics(
                    label: '${l.trackNext7}: ${s.next7.join(', ')}',
                    excludeSemantics: true,
                    child: SizedBox(
                      height: 28,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (final n in s.next7)
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 2),
                                child: Container(
                                  height: 4 + 24.0 * (n / ((s.next7.reduce((a, b) => a > b ? a : b)).clamp(1, 1 << 30))),
                                  decoration: BoxDecoration(
                                    color: scheme.primary.withValues(alpha: n == 0 ? 0.15 : 0.7),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Num extends StatelessWidget {
  const _Num(this.label, this.value, this.color);
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Column(children: [
          Text('$value', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: color)),
          Text(label, style: Theme.of(context).textTheme.labelSmall, textAlign: TextAlign.center),
        ]),
      );
}
