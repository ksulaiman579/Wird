import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/announcement/announcement_gate.dart';
import '../../features/whats_new/whats_new.dart';
import '../glass/glass.dart';
import '../ui/ui.dart';
import 'global_mini_player.dart';
import 'wird_tour_overlay.dart';

/// Persistent bottom navigation (Wird 2.0): Today · Read · Explore · More.
/// Read holds Quran, Hadith and Duas; Explore holds tools and study
/// resources; More holds progress, saved items, downloads and settings.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const _tourSeenKey = 'wird_tour_seen';
  final _scroll = List.generate(4, (_) => ScrollController());

  @override
  void dispose() {
    for (final c in _scroll) {
      c.dispose();
    }
    super.dispose();
  }

  /// Tapping the tab you're already on scrolls it back to the top (iPhone
  /// style); a second tap also returns to the tab's first page.
  void _onTab(int index) {
    if (index == widget.navigationShell.currentIndex) {
      final c = _scroll[index];
      if (c.hasClients && c.offset > 0) {
        final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
        reduce ? c.jumpTo(0) : c.animateTo(0, duration: const Duration(milliseconds: 380), curve: Curves.easeOutCubic);
        return;
      }
    }
    widget.navigationShell.goBranch(index, initialLocation: index == widget.navigationShell.currentIndex);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeShowIntros());
  }

  /// First-run users see the one-time tour; returning users who've just
  /// updated see the "What's new" dialog. A brand-new install never shows
  /// the changelog for the version it shipped with — [recordWhatsNewSeen]
  /// silently marks the current build as seen instead.
  Future<void> _maybeShowIntros() async {
    final prefs = await SharedPreferences.getInstance();
    final tourSeen = prefs.getBool(_tourSeenKey) ?? false;
    if (!tourSeen) {
      // Mark seen *before* showing (Item A7): the tour is a one-time
      // orientation aid, so navigating away or reloading mid-tour must not
      // make it reappear.
      await prefs.setBool(_tourSeenKey, true);
      await recordWhatsNewSeen();
      if (!mounted) return;
      await showWirdTourOverlay(context);
      return;
    }
    if (!mounted) return;
    await maybeShowWhatsNew(context);
    if (!mounted) return;
    // Maintainer broadcasts (PWA users get these here since they can't run
    // the background poll; Android users get whichever fires first).
    await maybeShowAnnouncement(context);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      // Tab screens scroll under the frosted bar (Look & feel blur).
      extendBody: true,
      body: TabScroll(controllers: _scroll, child: widget.navigationShell),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const GlobalMiniPlayer(),
          GlassNavBar(
            selectedIndex: widget.navigationShell.currentIndex,
            onDestinationSelected: _onTab,
            destinations: [
              NavigationDestination(
                icon: const AppIcon(WirdSymbol.home),
                label: l.navToday,
              ),
              NavigationDestination(
                icon: const AppIcon(WirdSymbol.read),
                label: l.navRead,
              ),
              NavigationDestination(
                icon: const AppIcon(WirdSymbol.explore),
                label: l.navExplore,
              ),
              NavigationDestination(
                icon: const AppIcon(WirdSymbol.more),
                label: l.navMore,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Gives each tab's root list its scroll controller (index 0 Today, 1 Read,
/// 2 Explore, 3 More), so the shell can scroll it to the top.
class TabScroll extends InheritedWidget {
  const TabScroll({super.key, required this.controllers, required super.child});
  final List<ScrollController> controllers;

  static ScrollController? of(BuildContext context, int tab) {
    final s = context.dependOnInheritedWidgetOfExactType<TabScroll>();
    return s == null || tab >= s.controllers.length ? null : s.controllers[tab];
  }

  @override
  bool updateShouldNotify(TabScroll old) => old.controllers != controllers;
}
