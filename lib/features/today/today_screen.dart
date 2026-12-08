import 'package:flutter/material.dart';
import 'ios_install_hint.dart';
import 'backup_reminder_card.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import '../../shared/widgets/app_shell.dart' show TabScroll;
import '../achievements/achievement_providers.dart';
import '../../core/platform/home_widget_sync.dart';
import '../khatmah/khatmah_screen.dart' show KhatmahTodayCard;
import '../../core/l10n/dates.dart';
import '../../core/theme/app_theme.dart';
import '../../core/db/database.dart';

import '../../core/gamification/streak_row.dart';
import '../../core/gamification/streak_service.dart' show liveStreak;
import '../../core/i18n/bidi.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';
import '../../shared/widgets/wird_home_header.dart';
import '../quran_browser/quran_providers.dart';
import '../quran_reader/reader_prefs.dart';
import '../quran_reader/reading_streak.dart';
import '../update/update_ui.dart';
import '../../core/learning/day_advice.dart';
import 'today_providers.dart';
import '../../shared/ui/wird_art.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Ensures today's daily_sessions row exists; result isn't used directly.
    ref.watch(ensureDailySessionProvider);

    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final profileAsync = ref.watch(userProfileStreamProvider);
    final breakdownAsync = ref.watch(todayBreakdownProvider);

    // 'Friend' was the old English placeholder for "no name given".
    final rawName = profileAsync.value?.name ?? '';
    final name = rawName == 'Friend' ? '' : rawName;

    return GlassScaffold(
      appBar: const WirdHomeHeader(),
      contentPadding: EdgeInsets.zero,
      scrollUnderBars: true,
      body: ListView(
        controller: TabScroll.of(context, 0),
        padding: EdgeInsets.fromLTRB(
          WirdSpace.lg,
          WirdSpace.sm,
          WirdSpace.lg,
          WirdSpace.xl + GlassScaffold.bottomBarInset(context),
        ),
        children: [
          // Greeting — tap to set or change the name.
          InkWell(
            borderRadius: BorderRadius.circular(WirdRadius.control),
            onTap: () => _editName(context, ref, name),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: WirdSpace.xs),
              child: Text(
                name.isEmpty ? l.todayGreeting : l.todayGreetingNamed(name),
                style: theme.textTheme.headlineSmall,
              ),
            ),
          ),
          const _HijriLine(),
          const SizedBox(height: WirdSpace.lg),
          const IosInstallHint(),
          const UpdateBanner(),
          breakdownAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(WirdSpace.xl),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, st) => Text(l.commonFailedToLoad('$e')),
            data: (breakdown) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (breakdown.easeBackActive) ...[
                  const _WelcomeBackBanner(),
                  const SizedBox(height: WirdSpace.md),
                ],
                const _CompletionCard(),
                _PlanPanel(breakdown: breakdown),
                const _AdviceLine(),
              ],
            ),
          ),
          const SizedBox(height: WirdSpace.lg),
          const KhatmahTodayCard(),
          const BackupReminderCard(),
          // Always one reading row: start, or continue where you left off.
          const _ContinueReadingCard(),
          const SizedBox(height: WirdSpace.md),
          _SectionLabel(l.todaySectionRemembrance),
          const _AdhkarTiles(),
          const SizedBox(height: WirdSpace.xl),
          const _StreakStrip(),
        ],
      ),
    );
  }
}

/// Small section heading.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: WirdSpace.xs,
        bottom: WirdSpace.sm,
        top: WirdSpace.sm,
      ),
      child: Text(text, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

/// Today's plan — the one bold block on the screen: how much is due, how
/// long it takes, the Sabaq / Sabqi / Manzil split, and a single Start.
class _PlanPanel extends ConsumerWidget {
  const _PlanPanel({required this.breakdown});

  final TodayBreakdown breakdown;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final glass = theme.extension<GlassTheme>() ?? GlassTheme.light;
    final on = glass.chromeForeground;
    final onSoft = on.withValues(alpha: 0.78);
    final streak = liveStreakOf(ref.watch(streakStateStreamProvider).value);

    // Today's completion: done vs the day's planned total. Sessions row is
    // the source of truth (planned is fixed at day start, done increments).
    final sessions = ref.watch(dailySessionsStreamProvider).value ?? const [];
    final today = _todayKey();
    final row = sessions.where((s) => s.day == today).firstOrNull;
    final planned =
        (row?.newItemsPlanned ?? breakdown.sabaqCount) +
        (row?.reviewsPlanned ?? breakdown.sabqiCount + breakdown.manzilCount);
    final done = (row?.newItemsDone ?? 0) + (row?.reviewsDone ?? 0);
    final ratio = planned == 0 ? 1.0 : (done / planned).clamp(0.0, 1.0);
    final allDone = breakdown.totalCount == 0;
    // Goal met but the planner already offers the next portion: say it's
    // done, and make further study an optional extra.
    final goalMet = planned > 0 && done >= planned;

    // Keep the home-screen widget in step with this card (Android only).
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => HomeWidgetSync.update(
        title: allDone ? l.todayGoalDone : l.todayGoalProgress(done, planned),
        detail: l.todayBreakdown(
          breakdown.sabaqCount,
          breakdown.sabqiCount + breakdown.manzilCount,
          breakdown.estimatedMinutes,
        ),
        streak: streak > 0 ? '🔥 $streak' : '',
        progress: (ratio * 100).round(),
      ),
    );

    final pct = (ratio * 100).round();
    return ClipRRect(
      borderRadius: BorderRadius.circular(WirdRadius.sheet),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [
              Color.lerp(glass.chromeColor, Colors.white, 0.06)!,
              glass.chromeColor,
              Color.lerp(glass.chromeColor, Colors.black, 0.18)!,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Painted mosque-arch scene fading into the card colour.
            SizedBox(
              height: 112,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    HeroScene.today.path,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, 0.35),
                    excludeFromSemantics: true,
                    cacheWidth: 1080,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.45, 1],
                        colors: [
                          glass.chromeColor.withValues(alpha: 0),
                          Color.lerp(glass.chromeColor, Colors.white, 0.03)!,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (allDone || goalMet)
                                  ? l.todayGoalDone
                                  : l.todayGoalProgress(done, planned),
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: on,
                              ),
                            ),
                            const SizedBox(height: WirdSpace.sm),
                            Text(
                              Bidi.isolateNumbers(
                                l.todayBreakdown(
                                  breakdown.sabaqCount,
                                  breakdown.sabqiCount + breakdown.manzilCount,
                                  breakdown.estimatedMinutes,
                                ),
                              ),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: onSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: WirdSpace.md),
                      // Live progress ring (real numbers, not artwork).
                      Semantics(
                        label: '$pct%',
                        excludeSemantics: true,
                        child: SizedBox.square(
                          dimension: 68,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox.expand(
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: ratio),
                                  duration: const Duration(milliseconds: 700),
                                  curve: Curves.easeOutCubic,
                                  builder: (_, v, _) =>
                                      CircularProgressIndicator(
                                        value: v,
                                        strokeWidth: 6,
                                        strokeCap: StrokeCap.round,
                                        color: glass.accent,
                                        backgroundColor: on.withValues(
                                          alpha: 0.16,
                                        ),
                                      ),
                                ),
                              ),
                              (allDone || goalMet)
                                  ? AppIcon(
                                      WirdSymbol.check,
                                      size: 26,
                                      color: glass.accent,
                                    )
                                  : Text(
                                      Bidi.isolateNumbers('$pct%'),
                                      style: theme.textTheme.titleSmall
                                          ?.copyWith(color: on),
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: WirdSpace.lg),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Track(
                        label: l.todaySabaq,
                        count: breakdown.sabaqCount,
                        color: on,
                        art: 'today/track_sabaq',
                      ),
                      _Track(
                        label: l.todaySabqi,
                        count: breakdown.sabqiCount,
                        color: on,
                        art: 'today/track_sabqi',
                      ),
                      _Track(
                        label: l.todayManzil,
                        count: breakdown.manzilCount,
                        color: on,
                        art: 'today/track_manzil',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: goalMet && !allDone
                        ? OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: on,
                              side: BorderSide(
                                color: on.withValues(alpha: 0.5),
                              ),
                            ),
                            onPressed: () => context.push('/session'),
                            icon: AppIcon(WirdSymbol.plus, size: 18, color: on),
                            label: Text(l.todayDoMore),
                          )
                        : FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: on,
                              foregroundColor: glass.chromeColor,
                              disabledBackgroundColor: on.withValues(
                                alpha: 0.2,
                              ),
                              disabledForegroundColor: onSoft,
                            ),
                            onPressed: allDone
                                ? null
                                : () => context.push('/session'),
                            icon: AppIcon(
                              allDone ? WirdSymbol.check : WirdSymbol.play,
                              size: 18,
                            ),
                            label: Text(
                              allDone ? l.todayAllDone : l.todayStartSession,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _todayKey() {
    final d = DateTime.now();
    return '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }
}

/// One of the three revision tracks in the plan panel.
class _Track extends StatelessWidget {
  const _Track({
    required this.label,
    required this.count,
    required this.color,
    this.art,
  });

  final String? art;
  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Expanded(
      child: Semantics(
        label: '$label: $count',
        excludeSemantics: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (art != null) ...[
              WirdArt(art!, size: 30),
              const SizedBox(height: 6),
            ],
            Text('$count', style: t.headlineSmall?.copyWith(color: color)),
            const SizedBox(height: 2),
            Text(
              label,
              style: t.labelSmall?.copyWith(
                color: color.withValues(alpha: 0.78),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomeBackBanner extends StatelessWidget {
  const _WelcomeBackBanner();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(WirdSpace.md),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(WirdRadius.card),
      ),
      child: Row(
        children: [
          const AppIcon(WirdSymbol.leaf, size: 20),
          const SizedBox(width: WirdSpace.sm),
          Expanded(child: Text(AppLocalizations.of(context).todayWelcomeBack)),
        ],
      ),
    );
  }
}

/// A plain tappable row: icon, title, optional subtitle, chevron.
class _NavRow extends StatelessWidget {
  const _NavRow({
    required this.symbol,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  final WirdSymbol symbol;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassCard(
      enableBlur: false,
      padding: const EdgeInsets.symmetric(
        horizontal: WirdSpace.lg,
        vertical: WirdSpace.md,
      ),
      onTap: onTap,
      child: Row(
        children: [
          AppIcon(symbol, size: 22),
          const SizedBox(width: WirdSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                if (subtitle != null)
                  Text(subtitle!, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          AppIcon(
            WirdSymbol.chevronRight,
            size: 18,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _AdhkarTiles extends StatelessWidget {
  const _AdhkarTiles();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    Widget tile(HeroScene scene, String title, String route) => Expanded(
      child: Semantics(
        button: true,
        label: title,
        excludeSemantics: true,
        child: HeroBanner(
          scene: scene,
          minHeight: 132,
          radius: WirdRadius.card,
          onTap: () => context.push(route),
          child: SizedBox(
            height: 100,
            child: Align(
              alignment: AlignmentDirectional.bottomStart,
              child: Text(
                title,
                style: t.titleSmall?.copyWith(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
    return Row(
      children: [
        tile(HeroScene.morning, l.exploreMorningAdhkarTitle, '/adhkar/morning'),
        const SizedBox(width: WirdSpace.sm),
        tile(HeroScene.evening, l.exploreEveningAdhkarTitle, '/adhkar/evening'),
      ],
    );
  }
}

/// Both streaks on one quiet card — secondary to the plan itself.
class _StreakStrip extends ConsumerWidget {
  const _StreakStrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final memo = liveStreakOf(ref.watch(streakStateStreamProvider).value);
    final reading = ref.watch(readingStreakProvider).value;
    final read = reading == null ? 0 : liveStreak(reading, DateTime.now());
    Widget item(WirdSymbol s, String label, int n) => Expanded(
      child: Semantics(
        label: '$label: ${l.todayStreakDays(n)}',
        excludeSemantics: true,
        child: Row(
          children: [
            AppIcon(s, size: 20),
            const SizedBox(width: WirdSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Bidi.isolateNumbers(l.todayStreakDays(n)),
                    style: theme.textTheme.titleSmall,
                  ),
                  Text(label, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    return GlassCard(
      enableBlur: false,
      onTap: () => context.push('/progress'),
      child: Row(
        children: [
          item(WirdSymbol.flame, l.todayCurrentStreak, memo),
          const SizedBox(width: WirdSpace.md),
          item(WirdSymbol.quran, l.todayReadingStreak, read),
        ],
      ),
    );
  }
}

class _ContinueReadingCard extends ConsumerWidget {
  const _ContinueReadingCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefsAsync = ref.watch(readerPrefsProvider);
    final metaAsync = ref.watch(quranMetaProvider);

    final hasReadBefore = prefsAsync.value?.hasReadBefore ?? false;
    final surah = hasReadBefore ? (prefsAsync.value?.lastSurah ?? 1) : 1;
    final l = AppLocalizations.of(context);
    final surahName = metaAsync.maybeWhen(
      data: (meta) =>
          meta.surahs.firstWhere((s) => s.number == surah).nameTransliterated,
      orElse: () => 'Surah $surah',
    );

    return _NavRow(
      symbol: WirdSymbol.read,
      title: hasReadBefore ? l.todayContinueReading : l.readerStartReading,
      subtitle: hasReadBefore ? surahName : l.readingBeginFatiha,
      onTap: () => context.push('/read?surah=$surah'),
    );
  }
}

/// Small dialog to set the name shown in the Today greeting.
Future<void> _editName(
  BuildContext context,
  WidgetRef ref,
  String current,
) async {
  final controller = TextEditingController(text: current);
  final l = AppLocalizations.of(context);
  final result = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l.obName),
      content: TextField(
        controller: controller,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        onSubmitted: (v) => Navigator.of(context).pop(v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(controller.text),
          child: Text(l.commonSave),
        ),
      ],
    ),
  );
  controller.dispose();
  if (result == null) return;
  final db = ref.read(appDatabaseProvider);
  await db
      .update(db.userProfiles)
      .write(UserProfilesCompanion(name: Value(result.trim())));
}

/// Today's Hijri date (can be turned off or shifted in Settings).
class _HijriLine extends ConsumerWidget {
  const _HijriLine();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(hijriPrefsProvider).value;
    if (prefs == null || !prefs.show) return const SizedBox.shrink();
    return Text(
      formatHijri(context, DateTime.now(), offsetDays: prefs.offset),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

/// One short, specific line on why today's plan is what it is.
/// Shown once every item in the plan has been learned (brief v4 Stage 3):
/// the plan moves to keep-up mode (reviews only) and the user can start a
/// new plan without losing anything.
class _CompletionCard extends ConsumerWidget {
  const _CompletionCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final done =
        ref.watch(achievementStatsProvider).value?.planFullyCompleted ?? false;
    if (!done) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: WirdSpace.md),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(WirdSpace.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.verified_rounded,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l.planDoneTitle, style: t.titleMedium)),
                ],
              ),
              const SizedBox(height: 6),
              Text(l.planDoneBody, style: t.bodyMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: () => context.push('/progress'),
                    child: Text(l.planDoneSummary),
                  ),
                  FilledButton(
                    onPressed: () => context.push('/settings/edit-plan'),
                    child: Text(l.planDoneNew),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdviceLine extends ConsumerWidget {
  const _AdviceLine();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(dayAdviceProvider).value;
    if (a == null || a.reasons.isEmpty) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    // Welcome-back already has its own banner above.
    final r = a.reasons.firstWhere(
      (x) => x != DayReason.welcomeBack,
      orElse: () => a.reasons.first,
    );
    if (r == DayReason.welcomeBack) return const SizedBox.shrink();
    final text = switch (r) {
      DayReason.revisionFirst => l.adviceRevisionFirst,
      DayReason.consolidate => l.adviceConsolidate,
      DayReason.readyForNew => l.adviceReadyForNew,
      DayReason.targetedPractice => l.adviceTargeted,
      DayReason.maintenance => l.adviceMaintenance,
      DayReason.welcomeBack => l.adviceWelcomeBack,
    };
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: WirdSpace.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lightbulb_outline_rounded,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '${l.adviceWhy}: ', style: t.labelMedium),
                  TextSpan(text: text, style: t.bodySmall),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
