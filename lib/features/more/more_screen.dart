import 'package:flutter/material.dart';
import '../../shared/widgets/app_shell.dart' show TabScroll;
import '../../core/build_flags.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:go_router/go_router.dart';

import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';

/// The "More" tab as the renders' Account & Settings hub (M23.4, render
/// bk48sq): the app's secondary destinations grouped into
/// Profile & Journey / App Preferences / Resources & Support sections of
/// illustrated hub cards, replacing the old flat tile list.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return GlassScaffold(
      appBar: GlassAppBar(largeTitleScroll: TabScroll.of(context, 3), title: Text(l.moreTitle)),
      contentPadding: EdgeInsets.zero,
      scrollUnderBars: true,
      body: ListView(
        controller: TabScroll.of(context, 3),
        padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + GlassScaffold.bottomBarInset(context)),
        children: [
          LargeTitle(l.moreTitle),
          SectionHeader(
            l.moreYourJourney,
            padding: const EdgeInsets.only(bottom: 12),
          ),
          HubCardGrid(
            children: [
              HubCard(
                glyph: WirdGlyph.compass,
                symbol: WirdSymbol.progress,
                art: 'reading/reading_progress',
                title: l.moreProgressTitle,
                description: l.moreProgressDesc,
                ctaLabel: l.commonReview,
                onTap: () => context.push('/progress'),
              ),
              HubCard(
                glyph: WirdGlyph.book,
                symbol: WirdSymbol.achievements,
                art: 'celebrations/celebration_trophy',
                title: l.moreAchievementsTitle,
                description: l.moreAchievementsDesc,
                ctaLabel: l.commonView,
                onTap: () => context.push('/achievements'),
              ),
              HubCard(
                glyph: WirdGlyph.scroll,
                symbol: WirdSymbol.bookmark,
                art: 'reading/bookmark_ribbon',
                title: l.bookmarksTitle,
                description: l.bookmarksDesc,
                ctaLabel: l.commonOpen,
                onTap: () => context.push('/bookmarks'),
              ),
            ],
          ),
          SectionHeader(l.moreLibraryDownloads),
          HubCardGrid(
            children: [
              HubCard(
                glyph: WirdGlyph.book,
                symbol: WirdSymbol.library,
                art: 'reading/library_books',
                title: l.knowledgeLibraryTitle,
                description: l.moreKnowledgeDesc,
                ctaLabel: l.commonExplore,
                onTap: () => context.push('/knowledge'),
              ),
              HubCard(
                glyph: WirdGlyph.scroll,
                symbol: WirdSymbol.download,
                art: 'explore_icons/offline_download',
                title: l.moreContentLibraryTitle,
                description: l.moreContentLibraryDesc,
                ctaLabel: l.commonOpen,
                onTap: () => context.push('/library'),
              ),
            ],
          ),
          if (kTestBuild)
            const _MoreTile(
              icon: WirdSymbol.settings,
              label: 'Run self-test',
              subtitle: 'Test version: checks the app and sends a report',
              route: '/selftest',
            ),
          SectionHeader(l.moreSettingsAbout),
          _MoreTile(
            icon: WirdSymbol.settings,
            label: l.commonSettings,
            subtitle: l.moreSettingsSubtitle,
            route: '/settings',
          ),
          _MoreTile(
            icon: WirdSymbol.about,
            label: l.aboutTitle,
            subtitle: l.moreAboutSubtitle,
            route: '/settings/about',
          ),
        ],
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({
    required this.icon,
    required this.label,
    required this.route,
    this.subtitle,
  });

  final WirdSymbol icon;
  final String label;
  final String? subtitle;
  final String route;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GlassCard(
        enableBlur: false,
        onTap: () => context.push(route),
        child: Row(
          children: [
            AppIcon(icon),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Theme.of(context).textTheme.titleSmall),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),
            AppIcon(WirdSymbol.chevronRight,
                size: 18,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
