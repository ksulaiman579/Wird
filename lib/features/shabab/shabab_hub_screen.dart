import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../shared/glass/glass.dart';
import '../../shared/ui/state_view.dart';
import '../../shared/ui/ui.dart';
import 'shabab_catalogue.dart';
import 'shabab_player_screen.dart';

String shababTopicName(AppLocalizations l, String topic) => switch (topic) {
  'prayer' => l.shababTopicPrayer,
  'aqeedah' => l.shababTopicAqeedah,
  'quran' => l.shababTopicQuran,
  'hadith' => l.shababTopicHadith,
  'character' => l.shababTopicCharacter,
  'ramadan_zakah' => l.shababTopicRamadan,
  _ => l.shababTopicGeneral,
};

/// Only for lessons not cleared for in-app playback, or when the embedded
/// player fails: opens the official YouTube app or site.
Future<void> openOnYouTube(String url) =>
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

/// Shabab Us Sunnah hub: English channel in the English app, Bangla
/// channel in the Bengali app.
class ShababHubScreen extends ConsumerStatefulWidget {
  const ShababHubScreen({super.key});

  @override
  ConsumerState<ShababHubScreen> createState() => _ShababHubScreenState();
}

class _ShababHubScreenState extends ConsumerState<ShababHubScreen> {
  String? _topic;
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final t = Theme.of(context).textTheme;
    final async = ref.watch(shababCatalogueProvider(lang));
    return GlassScaffold(
      appBar: GlassAppBar(title: Text(l.shababTitle)),
      contentPadding: EdgeInsets.zero,
      body: async.when(
        loading: () => const LoadingSkeleton(),
        error: (e, _) => StateView(
          kind: StateKind.error,
          message: l.commonFailedToLoad('$e'),
        ),
        data: (cat) {
          if (!shababLanguages.contains(lang) || cat.lessons.isEmpty) {
            return StateView(
              kind: StateKind.noResults,
              message: l.shababSubtitle,
            );
          }
          final topics = {for (final x in cat.loose) x.topic}.toList();
          final q = _q.trim().toLowerCase();
          final loose = [
            for (final x in cat.loose)
              if ((_topic == null || x.topic == _topic) &&
                  (q.isEmpty || x.title.toLowerCase().contains(q)))
                x,
          ];
          final searchHits = q.isEmpty
              ? const <ShababLesson>[]
              : [
                  for (final x in cat.lessons)
                    if (x.title.toLowerCase().contains(q)) x,
                ];
          final progress =
              ref.watch(shababAllProgressProvider).value ?? const [];
          ShababLesson? les(String id) => cat.lesson(id);
          final continuing = [
            for (final p in progress)
              if (les(p.videoId) != null &&
                  p.positionSec > 30 &&
                  (p.durationSec == null ||
                      p.positionSec < p.durationSec! - 30))
                les(p.videoId)!,
          ].take(5).toList();
          final saved = [
            for (final p in progress)
              if (p.bookmarked && les(p.videoId) != null) les(p.videoId)!,
          ];
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              HeroBanner(
                scene: HeroScene.lantern,
                minHeight: 150,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 118),
                  child: Align(
                    alignment: AlignmentDirectional.bottomStart,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.shababTitle,
                          style: t.titleLarge?.copyWith(color: Colors.white),
                        ),
                        Text(
                          l.shababSubtitle,
                          style: t.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (cat.isDraft)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(l.shababDraft, style: t.bodySmall),
                ),
              const SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  hintText: l.shababSearchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _q = v),
              ),
              if (q.isNotEmpty) ...[
                const SizedBox(height: 8),
                for (final x in searchHits) LessonRow(lesson: x),
                if (searchHits.isEmpty)
                  StateView(
                    kind: StateKind.noResults,
                    message: l.shababSearchHint,
                    compact: true,
                  ),
              ] else ...[
                if (continuing.isNotEmpty) ...[
                  SectionHeader(l.shababContinueWatching),
                  for (final x in continuing) LessonRow(lesson: x),
                ],
                if (saved.isNotEmpty) ...[
                  SectionHeader(l.shababSaved),
                  for (final x in saved) LessonRow(lesson: x),
                ],
                SectionHeader(l.shababSeries),
                for (final s in cat.series)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _SeriesTile(series: s, catalogue: cat),
                  ),
                SectionHeader(l.shababLatest),
                if (topics.length > 1)
                  SizedBox(
                    height: 44,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        for (final tp in topics)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: FilterChip(
                              label: Text(shababTopicName(l, tp)),
                              selected: _topic == tp,
                              onSelected: (on) =>
                                  setState(() => _topic = on ? tp : null),
                            ),
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                for (final x in loose) LessonRow(lesson: x),
              ],
              const SizedBox(height: 16),
              if (cat.channels[lang] case final url?)
                OutlinedButton.icon(
                  onPressed: () => openOnYouTube(url),
                  icon: const AppIcon(WirdSymbol.externalLink, size: 18),
                  label: Text(l.shababOpenChannel),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _SeriesTile extends StatelessWidget {
  const _SeriesTile({required this.series, required this.catalogue});
  final ShababSeries series;
  final ShababCatalogue catalogue;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final first = catalogue.lesson(series.lessonIds.first);
    return GlassCard(
      enableBlur: false,
      padding: const EdgeInsets.all(10),
      onTap: () => context.push('/shabab/series/${series.id}'),
      child: Row(
        children: [
          if (first != null) _Thumb(url: first.thumbnail, width: 112),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  series.title,
                  style: t.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${shababTopicName(l, series.topic)} · ${l.shababLessonCount(series.lessonIds.length)}',
                  style: t.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One lesson: thumbnail and title; tapping opens it on YouTube.
class LessonRow extends StatelessWidget {
  const LessonRow({super.key, required this.lesson});
  final ShababLesson lesson;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GlassCard(
        enableBlur: false,
        padding: const EdgeInsets.all(10),
        onTap: () => context.push('/shabab/watch/${lesson.id}'),
        child: Semantics(
          button: true,
          child: Row(
            children: [
              _Thumb(url: lesson.thumbnail, width: 96),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  lesson.title,
                  style: t.bodyMedium,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const AppIcon(WirdSymbol.play, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.url, required this.width});
  final String url;
  final double width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: width,
        height: width * 9 / 16,
        child: Image.network(
          url,
          fit: BoxFit.cover,
          excludeFromSemantics: true,
          errorBuilder: (_, _, _) => ColoredBox(
            color: scheme.primaryContainer,
            child: const Center(child: AppIcon(WirdSymbol.play, size: 24)),
          ),
        ),
      ),
    );
  }
}

/// A series' lessons in part order.
class ShababSeriesScreen extends ConsumerWidget {
  const ShababSeriesScreen({super.key, required this.seriesId});
  final String seriesId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final async = ref.watch(shababCatalogueProvider(lang));
    return async.when(
      loading: () =>
          const GlassScaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => GlassScaffold(
        body: StateView(
          kind: StateKind.error,
          message: l.commonFailedToLoad('$e'),
        ),
      ),
      data: (cat) {
        final s = cat.series.where((x) => x.id == seriesId).firstOrNull;
        if (s == null) {
          return GlassScaffold(
            appBar: GlassAppBar(title: Text(l.shababTitle)),
            body: StateView(
              kind: StateKind.noResults,
              message: l.shababSubtitle,
            ),
          );
        }
        return GlassScaffold(
          appBar: GlassAppBar(title: Text(s.title)),
          contentPadding: EdgeInsets.zero,
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final id in s.lessonIds)
                if (cat.lesson(id) case final x?) LessonRow(lesson: x),
              const SizedBox(height: 8),
              if (s.lessonIds.isNotEmpty)
                FilledButton.icon(
                  // Plays the series here, in order (Next moves along it).
                  onPressed: () =>
                      context.push('/shabab/watch/${s.lessonIds.first}'),
                  icon: const AppIcon(WirdSymbol.play, size: 18),
                  label: Text(l.shababWatch),
                ),
            ],
          ),
        );
      },
    );
  }
}
