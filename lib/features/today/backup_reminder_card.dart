import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/backup/backup_service.dart';
import '../../core/db/database.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/glass/glass.dart';

/// Progress lives only on the phone. About once a month, once there is
/// something to lose, gently suggest saving a backup file somewhere else.
const _snoozeKey = 'backup_reminder_snoozed_at';
const _everyDays = 30;

final _showBackupReminderProvider = FutureProvider.autoDispose<bool>((
  ref,
) async {
  final prefs = await SharedPreferences.getInstance();
  DateTime? at(String k) => DateTime.tryParse(prefs.getString(k) ?? '');
  final now = DateTime.now();
  bool recent(DateTime? t) =>
      t != null && now.difference(t).inDays < _everyDays;
  if (recent(at(BackupService.lastExportPrefKey)) || recent(at(_snoozeKey))) {
    return false;
  }
  final db = ref.watch(appDatabaseProvider);
  final items =
      await (db.selectOnly(db.reviewLogs)
            ..addColumns([db.reviewLogs.id.count()]))
          .map((r) => r.read(db.reviewLogs.id.count()) ?? 0)
          .getSingle();
  // Only once there are real reviews to lose (a plan alone isn't progress).
  return items >= 7;
});

class BackupReminderCard extends ConsumerWidget {
  const BackupReminderCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final show = ref.watch(_showBackupReminderProvider).value ?? false;
    if (!show) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: WirdSpace.md),
      child: GlassCard(
        enableBlur: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.backupReminderTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: WirdSpace.xs),
            Text(l.backupReminderBody, style: theme.textTheme.bodyMedium),
            const SizedBox(height: WirdSpace.sm),
            Wrap(
              spacing: WirdSpace.sm,
              children: [
                FilledButton(
                  onPressed: () async {
                    await BackupService(
                      ref.read(appDatabaseProvider),
                    ).exportViaShare();
                    ref.invalidate(_showBackupReminderProvider);
                  },
                  child: Text(l.backupReminderAction),
                ),
                TextButton(
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setString(
                      _snoozeKey,
                      DateTime.now().toIso8601String(),
                    );
                    ref.invalidate(_showBackupReminderProvider);
                  },
                  child: Text(l.backupReminderLater),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
