import 'package:flutter_svg/flutter_svg.dart';
import '../../core/haptics.dart';
import '../achievements/achievements_screen.dart' show achievementBadgeAsset;
import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/glass/glass.dart';
import '../achievements/achievement_l10n.dart';
import 'celebration_screen.dart';
import 'new_material_flow.dart';
import 'review_with_exercise.dart';
import 'session_controller.dart';
import '../../shared/ui/state_view.dart';

class SessionScreen extends ConsumerWidget {
  const SessionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(sessionControllerProvider, (previous, next) {
      final newlyUnlocked = next.value?.newlyUnlockedAchievements ?? const [];
      if (newlyUnlocked.isEmpty) return;
      Haptics.success();
      showDialog<void>(
        context: context,
        builder: (context) {
          final l = AppLocalizations.of(context);
          final t = Theme.of(context).textTheme;
          return AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final r in newlyUnlocked.take(3)) ...[
                  SvgPicture.asset(
                    achievementBadgeAsset(r.id),
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    achievementTitle(l, r),
                    style: t.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                ],
                Text(
                  l.sessionAchievementUnlocked(
                    newlyUnlocked.map((r) => achievementTitle(l, r)).join(', '),
                  ),
                  style: t.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l.commonContinue),
              ),
            ],
          );
        },
      );
    });

    final sessionAsync = ref.watch(sessionControllerProvider);

    return sessionAsync.when(
      loading: () =>
          const GlassScaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stack) => GlassScaffold(
        body: StateView(
          kind: StateKind.error,
          message: AppLocalizations.of(context).commonFailedToLoad('$error'),
        ),
      ),
      data: (session) {
        final current = session.current;
        if (current == null) {
          final streak = session.justCompletedStreak;
          if (streak != null) {
            return CelebrationScreen(
              streakCount: streak,
              onContinue: () => context.pop(),
            );
          }
          return GlassScaffold(
            appBar: GlassAppBar(
              title: Text(AppLocalizations.of(context).sessionTitle),
            ),
            body: StateView(
              kind: StateKind.success,
              message: AppLocalizations.of(context).sessionNothingToDo,
              actionLabel: AppLocalizations.of(context).commonContinue,
              onAction: () => context.pop(),
            ),
          );
        }

        return GlassScaffold(
          appBar: GlassAppBar(
            title: Text(AppLocalizations.of(context).sessionTitle),
          ),
          body: switch (current.phase) {
            SessionItemPhase.newItem => NewMaterialFlow(
              key: ValueKey(current.srsItem.contentKey),
              item: current.srsItem,
              onGraded: (grade) => ref
                  .read(sessionControllerProvider.notifier)
                  .gradeCurrent(grade),
            ),
            SessionItemPhase.review => ReviewWithExercise(
              key: ValueKey(current.srsItem.contentKey),
              item: current.srsItem,
              onGraded: (grade) => ref
                  .read(sessionControllerProvider.notifier)
                  .gradeCurrent(grade),
            ),
          },
        );
      },
    );
  }
}
