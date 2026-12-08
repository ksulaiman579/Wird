import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/widgets/app_shell.dart' show TabScroll;
import '../../core/theme/app_theme.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';
import '../quran_browser/quran_providers.dart';
import '../quran_reader/reader_prefs.dart';
import '../../shared/ui/wird_art.dart';

/// The "Read" tab (Wird 2.0): one place for Quran, Hadith and Duas.
/// A continue-reading panel on top, then a row for each library, then the
/// daily adhkar and saved items. The `/quran`, `/hadith` and `/duas` route
/// trees are unchanged; they open on top of this tab.
class ReadingHubScreen extends ConsumerWidget {
  const ReadingHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(readerPrefsProvider).value;
    // Only offer "Continue" once a real read has been saved (Item 1.10).
    final hasReadBefore = prefs?.hasReadBefore ?? false;
    final surah = prefs?.lastSurah ?? 1;
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final glass = theme.extension<GlassTheme>() ?? GlassTheme.light;
    final surahName = ref
        .watch(quranMetaProvider)
        .maybeWhen(
          data: (meta) => meta.surahs
              .firstWhere((s) => s.number == surah)
              .nameTransliterated,
          orElse: () => 'Surah $surah',
        );

    return GlassScaffold(
      appBar: GlassAppBar(
        largeTitleScroll: TabScroll.of(context, 1),
        title: Text(l.navRead),
        actions: [
          IconButton(
            tooltip: l.searchTitle,
            icon: const AppIcon(WirdSymbol.search),
            onPressed: () => context.push('/search'),
          ),
          IconButton(
            tooltip: l.bookmarksTitle,
            icon: const AppIcon(WirdSymbol.bookmark),
            onPressed: () => context.push('/bookmarks'),
          ),
        ],
      ),
      contentPadding: EdgeInsets.zero,
      scrollUnderBars: true,
      body: ListView(
        controller: TabScroll.of(context, 1),
        padding: const EdgeInsets.all(WirdSpace.lg).copyWith(
          bottom: WirdSpace.lg + GlassScaffold.bottomBarInset(context),
        ),
        children: [
          LargeTitle(l.navRead),
          // Continue / start reading — the one primary action here.
          Material(
            color: glass.chromeColor,
            borderRadius: BorderRadius.circular(WirdRadius.sheet),
            child: InkWell(
              borderRadius: BorderRadius.circular(WirdRadius.sheet),
              onTap: () =>
                  context.push('/read?surah=${hasReadBefore ? surah : 1}'),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    AppIcon(WirdSymbol.read, size: 32, color: glass.accent),
                    const SizedBox(width: WirdSpace.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hasReadBefore
                                ? l.readerContinueReading
                                : l.readerStartReading,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: glass.chromeForeground,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            hasReadBefore ? surahName : l.readingBeginFatiha,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: glass.chromeForeground.withValues(
                                alpha: 0.78,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppIcon(
                      WirdSymbol.play,
                      size: 22,
                      color: glass.chromeForeground,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: WirdSpace.xl),
          _SceneCard(
            scene: HeroScene.quran,
            title: l.navQuran,
            subtitle: l.readHubQuranDesc,
            height: 170,
            onTap: () => context.push('/quran'),
          ),
          const SizedBox(height: WirdSpace.md),
          _LibraryRow(
            symbol: WirdSymbol.hadith,
            art: 'reading/hadith_collection',
            title: l.navHadith,
            subtitle: l.readHubHadithDesc,
            onTap: () => context.push('/hadith'),
          ),
          const SizedBox(height: WirdSpace.sm),
          _SceneCard(
            scene: HeroScene.dua,
            title: l.navDuas,
            subtitle: l.readHubDuasDesc,
            height: 150,
            onTap: () => context.push('/duas'),
          ),
          const SizedBox(height: WirdSpace.md),
          const SizedBox(height: WirdSpace.lg),
          Row(
            children: [
              Expanded(
                child: _SceneCard(
                  scene: HeroScene.morning,
                  title: l.exploreMorningAdhkarTitle,
                  height: 120,
                  onTap: () => context.push('/adhkar/morning'),
                ),
              ),
              const SizedBox(width: WirdSpace.md),
              Expanded(
                child: _SceneCard(
                  scene: HeroScene.evening,
                  title: l.exploreEveningAdhkarTitle,
                  height: 120,
                  onTap: () => context.push('/adhkar/evening'),
                ),
              ),
            ],
          ),
          const SizedBox(height: WirdSpace.md),
          _LibraryRow(
            symbol: WirdSymbol.bookmark,
            art: 'reading/bookmark_ribbon',
            title: l.bookmarksTitle,
            subtitle: l.bookmarksDesc,
            onTap: () => context.push('/bookmarks'),
          ),
        ],
      ),
    );
  }
}

class _LibraryRow extends StatelessWidget {
  const _LibraryRow({
    required this.symbol,
    this.art,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final WirdSymbol symbol;
  final String? art;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: WirdSpace.sm),
      child: GlassCard(
        enableBlur: false,
        padding: const EdgeInsets.all(WirdSpace.lg),
        onTap: onTap,
        child: Row(
          children: [
            if (art != null)
              WirdArt(art!, size: 56)
            else
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(WirdRadius.control),
                ),
                child: AppIcon(symbol, size: 26),
              ),
            const SizedBox(width: WirdSpace.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(subtitle, style: theme.textTheme.bodySmall),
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
      ),
    );
  }
}

class _SceneCard extends StatelessWidget {
  const _SceneCard({
    required this.scene,
    required this.title,
    this.subtitle,
    required this.height,
    required this.onTap,
  });

  final HeroScene scene;
  final String title;
  final String? subtitle;
  final double height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      label: subtitle == null ? title : '$title. $subtitle',
      excludeSemantics: true,
      child: HeroBanner(
        scene: scene,
        minHeight: height,
        radius: WirdRadius.card,
        onTap: onTap,
        child: SizedBox(
          height: height - 32,
          child: Align(
            alignment: AlignmentDirectional.bottomStart,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: t.titleMedium?.copyWith(color: Colors.white),
                  ),
                ),
                if (subtitle != null)
                  Flexible(
                    child: Text(
                      subtitle!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: t.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
