import 'package:flutter/material.dart';
import '../../core/i18n/bidi.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/gamification/achievements.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';
import 'achievement_l10n.dart';
import 'achievement_providers.dart';
import '../../shared/ui/state_view.dart';

/// Which themed journey an achievement rule belongs to (M23.7, render
/// qz6f2v) — derived from the rule id so it stays in sync with
/// `buildAchievementRules()` without a second source of truth.
enum _Journey { quran, hadith, devotion, consistency }

_Journey _journeyOf(String id) {
  if (id.startsWith('hadith_') || id.startsWith('recall_hadith')) {
    return _Journey.hadith;
  }
  if (id.startsWith('recall_dua')) return _Journey.devotion;
  if (id.startsWith('streak_')) return _Journey.consistency;
  if (id.startsWith('dua_') ||
      id == 'adhkar_7day' ||
      id == 'early_bird' ||
      id == 'night_owl') {
    return _Journey.devotion;
  }
  // first_ayah, first_surah, juz_*, plan_complete, and any future
  // Quran-memorization rules.
  return _Journey.quran;
}

String _journeyTitle(_Journey j, AppLocalizations l) => switch (j) {
  _Journey.quran => l.achievementsQuranicJourney,
  _Journey.hadith => l.achievementsPathOfHadith,
  _Journey.devotion => l.achievementsDhikrDevotion,
  _Journey.consistency => l.achievementsConsistency,
};

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final achievementsAsync = ref.watch(achievementsStreamProvider);

    return GlassScaffold(
      appBar: GlassAppBar(
        title: Text(AppLocalizations.of(context).achievementsTitle),
      ),
      contentPadding: EdgeInsets.zero,
      body: achievementsAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (error, stack) => StateView(
          kind: StateKind.error,
          message: AppLocalizations.of(context).commonFailedToLoad('$error'),
        ),
        data: (unlocked) {
          final unlockedIds = unlocked.map((a) => a.achievementId).toSet();
          final rules = buildAchievementRules();
          final total = rules.length;
          final done = rules.where((r) => unlockedIds.contains(r.id)).length;
          // Point-in-time snapshot for locked-badge progress hints (1.23);
          // null while it loads — tiles just omit the hint then.
          final stats = ref.watch(achievementStatsProvider).value;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _OverallBar(done: done, total: total),
              for (final journey in _Journey.values)
                ..._journeySection(context, journey, rules, unlockedIds, stats),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _journeySection(
    BuildContext context,
    _Journey journey,
    List<AchievementRule> rules,
    Set<String> unlockedIds,
    AchievementStats? stats,
  ) {
    final inJourney = rules.where((r) => _journeyOf(r.id) == journey).toList();
    if (inJourney.isEmpty) return const [];
    return [
      SectionHeader(_journeyTitle(journey, AppLocalizations.of(context))),
      _JourneyGrid(rules: inJourney, unlockedIds: unlockedIds, stats: stats),
    ];
  }
}

/// One journey's badges: earned first, then the closest locked ones. Long
/// journeys (the 30 juz) show 9 and fold the rest behind "Show all", so the
/// screen isn't a wall of identical grey badges.
class _JourneyGrid extends StatefulWidget {
  const _JourneyGrid({
    required this.rules,
    required this.unlockedIds,
    required this.stats,
  });

  final List<AchievementRule> rules;
  final Set<String> unlockedIds;
  final AchievementStats? stats;

  @override
  State<_JourneyGrid> createState() => _JourneyGridState();
}

class _JourneyGridState extends State<_JourneyGrid> {
  static const _folded = 9;
  bool _all = false;

  double _closeness(AchievementRule r) {
    final st = widget.stats;
    final p = st == null ? null : r.progressOf?.call(st);
    if (p == null || p.$2 == 0) return 0;
    return p.$1 / p.$2;
  }

  @override
  Widget build(BuildContext context) {
    final earned = widget.rules
        .where((r) => widget.unlockedIds.contains(r.id))
        .toList();
    final locked =
        widget.rules.where((r) => !widget.unlockedIds.contains(r.id)).toList()
          ..sort((a, b) {
            // Closest first; ties keep the book order (List.sort isn't stable).
            final c = _closeness(b).compareTo(_closeness(a));
            return c != 0
                ? c
                : widget.rules.indexOf(a).compareTo(widget.rules.indexOf(b));
          });
    final ordered = [...earned, ...locked];
    final shown = _all || ordered.length <= _folded
        ? ordered
        : ordered.take(_folded).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
          itemCount: shown.length,
          itemBuilder: (context, i) => _BadgeTile(
            rule: shown[i],
            isUnlocked: widget.unlockedIds.contains(shown[i].id),
            stats: widget.stats,
          ),
        ),
        if (ordered.length > _folded)
          TextButton(
            onPressed: () => setState(() => _all = !_all),
            child: Text(
              _all
                  ? AppLocalizations.of(context).commonShowLess
                  : AppLocalizations.of(context).commonShowAll(ordered.length),
            ),
          ),
      ],
    );
  }
}

/// The render's "Unlocked: n / total" progress header.
class _OverallBar extends StatelessWidget {
  const _OverallBar({required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratio = total == 0 ? 0.0 : done / total;
    return GlassCard(
      enableBlur: false,
      child: Row(
        children: [
          Image.asset(
            illusPath('trophy_milestone_illustration'),
            width: 64,
            height: 64,
            excludeFromSemantics: true,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        AppLocalizations.of(context).achievementsUnlocked,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    Text(
                      Bidi.isolate('$done / $total'),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 8,
                    color: theme.colorScheme.primary,
                    backgroundColor: theme.colorScheme.primary.withValues(
                      alpha: 0.18,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({required this.rule, required this.isUnlocked, this.stats});

  final AchievementRule rule;
  final bool isUnlocked;
  final AchievementStats? stats;

  /// The Wird asset-pack badge for each rule (12 designs for 47 rules).
  /// Badge art from the Wird 2.0 pack (`assets/wird/art/badges`). The pack
  /// had two identical pairs; juz_master and morning_remembrance were
  /// redrawn in the pack's style (2026-11-27), so no two rules share art
  /// used for one kind of achievement only.
  static String _badgeFor(String id) => achievementBadgeAsset(id);

  static int? _juzNumber(String id) {
    if (!id.startsWith('juz_')) return null;
    final n = int.tryParse(id.substring(4));
    return (n == null || n == 1 || n == 30) ? null : n;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // "how close am I" hint for still-locked, countable badges (Item 1.23).
    final (int, int)? progress = (!isUnlocked && stats != null)
        ? rule.progressOf?.call(stats!)
        : null;

    return Tooltip(
      message: achievementDescription(AppLocalizations.of(context), rule),
      child: GlassCard(
        enableBlur: false,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: AlignmentDirectional.bottomEnd,
              children: [
                // Locked badges are greyed out, not hidden.
                Opacity(
                  opacity: isUnlocked ? 1.0 : 0.45,
                  child: ColorFiltered(
                    colorFilter: isUnlocked
                        ? const ColorFilter.mode(
                            Colors.transparent,
                            BlendMode.dst,
                          )
                        : const ColorFilter.matrix(<double>[
                            0.2126,
                            0.7152,
                            0.0722,
                            0,
                            0,
                            0.2126,
                            0.7152,
                            0.0722,
                            0,
                            0,
                            0.2126,
                            0.7152,
                            0.0722,
                            0,
                            0,
                            0,
                            0,
                            0,
                            1,
                            0,
                          ]),
                    child: SvgPicture.asset(
                      _badgeFor(rule.id),
                      width: 60,
                      height: 60,
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
                // The 28 middle juz share one design; the number tells
                // them apart at a glance.
                if (_juzNumber(rule.id) case final n?)
                  PositionedDirectional(
                    top: 0,
                    start: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: isUnlocked
                            ? scheme.secondary
                            : scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$n',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: isUnlocked
                              ? scheme.onSecondary
                              : scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                if (!isUnlocked)
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(
                      WirdSymbol.lock,
                      size: 13,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Text(
                achievementTitle(AppLocalizations.of(context), rule),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isUnlocked
                      ? null
                      : scheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ),
            if (progress != null) ...[
              const SizedBox(height: 2),
              Text(
                Bidi.isolate('${progress.$1} / ${progress.$2}'),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Badge art for an achievement rule id (Wird 2.0 pack).
String achievementBadgeAsset(String id) {
  final f = switch (id) {
    'first_ayah' => 'learning_sprout',
    'first_surah' => 'surah_complete',
    'juz_1' => 'quran_first_page',
    'juz_30' => 'quran_khatmah',
    'hadith_10' => 'hadith_explorer',
    'hadith_20' => 'knowledge_tree',
    'hadith_30' => 'wisdom_seeker',
    'hadith_40' => 'scholar_crown',
    'dua_5' => 'dua_practitioner',
    'dua_15' => 'guidance_light',
    'dua_30' => 'gift_of_effort',
    'streak_7' => 'daily_streak',
    'streak_30' => 'calendar_commitment',
    'streak_100' => 'consistency_champion',
    'streak_365' => 'diamond_effort',
    'early_bird' => 'morning_remembrance',
    'night_owl' => 'evening_remembrance',
    'adhkar_7day' => 'dhikr_streak',
    'plan_complete' => 'goal_achiever',
    _ when id.startsWith('juz_') => 'juz_master',
    _ => 'retention_builder',
  };
  return 'assets/wird/art/badges/$f.svg';
}
