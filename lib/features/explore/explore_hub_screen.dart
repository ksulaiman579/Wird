import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:go_router/go_router.dart';

import '../../shared/widgets/app_shell.dart' show TabScroll;
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';
import '../shabab/shabab_catalogue.dart' show shababLanguages;

/// The "Explore" tab (Wird 2.0): search, then study resources, dhikr
/// tools and calculators. Quran, Hadith and Duas live in the Read tab.
class ExploreHubScreen extends StatelessWidget {
  const ExploreHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return GlassScaffold(
      appBar: GlassAppBar(
        largeTitleScroll: TabScroll.of(context, 2),
        title: Text(l.exploreTitle),
      ),
      contentPadding: EdgeInsets.zero,
      scrollUnderBars: true,
      body: ListView(
        controller: TabScroll.of(context, 2),
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + GlassScaffold.bottomBarInset(context),
        ),
        children: [
          LargeTitle(l.exploreTitle),
          // Cream rounded search field per the renders' "Resource
          // Explorer" — tapping it opens the global search screen (a real
          // field there; this is a lightweight launcher so the hub itself
          // stays a simple scroll).
          _SearchLauncher(onTap: () => context.push('/search')),
          SectionHeader(l.exploreSectionStudy),
          HubCardGrid(
            children: [
              HubCard(
                glyph: WirdGlyph.book,
                symbol: WirdSymbol.library,
                art: 'explore_icons/knowledge_library',
                title: l.knowledgeLibraryTitle,
                description: l.exploreKnowledgeDesc,
                ctaLabel: l.commonExplore,
                onTap: () => context.push('/knowledge'),
              ),
              HubCard(
                glyph: WirdGlyph.book,
                symbol: WirdSymbol.calendarCheck,
                art: 'explore_icons/khatmah_plan',
                title: l.khatmahTitle,
                description: l.khatmahDesc,
                ctaLabel: l.commonOpen,
                onTap: () => context.push('/khatmah'),
              ),
              // Al-Manhaj is hidden until it launches (review 2026-12-07).
              // English channel for English, Bangla channel for Bengali;
              // other languages don't have Shabab content.
              if (shababLanguages.contains(
                Localizations.localeOf(context).languageCode,
              ))
                HubCard(
                  glyph: WirdGlyph.book,
                  symbol: WirdSymbol.play,
                  art: 'reading/recitation_audio',
                  title: l.shababTitle,
                  description: l.shababSubtitle,
                  ctaLabel: l.commonOpen,
                  onTap: () => context.push('/shabab'),
                ),
            ],
          ),
          SectionHeader(l.exploreSectionDhikr),
          HubCardGrid(
            children: [
              HubCard(
                glyph: WirdGlyph.misbaha,
                symbol: WirdSymbol.tasbih,
                art: 'tasbih/tasbih_beads',
                title: l.exploreTasbihTitle,
                description: l.exploreTasbihDesc,
                ctaLabel: l.exploreOpenTasbih,
                onTap: () => context.push('/tasbih'),
              ),
              HubCard(
                glyph: WirdGlyph.book,
                symbol: WirdSymbol.names99,
                art: 'explore_icons/names_medallion',
                title: l.namesOfAllahTitle,
                description: l.exploreNamesDesc,
                ctaLabel: l.exploreOpenNames,
                onTap: () => context.push('/asma'),
              ),
            ],
          ),
          SectionHeader(l.exploreSectionCalcNavigate),
          HubCardGrid(
            children: [
              HubCard(
                glyph: WirdGlyph.compass,
                symbol: WirdSymbol.qibla,
                art: 'explore_icons/qibla_compass',
                title: l.qiblaTitle,
                description: l.exploreQiblaDesc,
                ctaLabel: l.exploreFindQibla,
                onTap: () => context.push('/qibla'),
              ),
              HubCard(
                glyph: WirdGlyph.scale,
                art: 'explore_icons/zakah_calculator',
                title: l.zakahTitle,
                description: l.exploreZakahDesc,
                ctaLabel: l.exploreCalculate,
                onTap: () => context.push('/zakah'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SearchLauncher extends StatelessWidget {
  const _SearchLauncher({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassCard(
      enableBlur: false,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          AppIcon(WirdSymbol.search, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppLocalizations.of(context).exploreSearchHint,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
