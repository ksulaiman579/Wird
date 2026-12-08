import 'package:flutter/material.dart';
import 'core/build_flags.dart';
import 'features/selftest/recording_set_screen.dart';
import 'features/settings/look_feel_screen.dart';
import 'features/selftest/guided_tests.dart';
import 'features/selftest/self_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/content/hadith_pack_repository.dart' show hadithCollections;
import 'core/db/database.dart';
import 'features/bookmarks/bookmarks_screen.dart';
import 'features/khatmah/khatmah_screen.dart';
import 'features/achievements/achievements_screen.dart';
import 'features/adhan/adhan_playing_screen.dart';
import 'features/asma/asma_screen.dart';
import 'features/almanhaj/almanhaj_screen.dart';
import 'features/adhkar/adhkar_reader_screen.dart';
import 'features/downloads/downloads_screen.dart';
import 'features/downloads/library_screen.dart';
import 'features/dua/dua_categories_screen.dart';
import 'features/explore/explore_hub_screen.dart';
import 'features/explore/global_search_screen.dart';
import 'features/library/book_list_screen.dart';
import 'features/library/book_reader_screen.dart';
import 'features/library/knowledge_library_screen.dart';
import 'features/dua/dua_category_screen.dart';
import 'features/dua/dua_group_screen.dart';
import 'features/hadith/hadith_detail_screen.dart';
import 'features/hadith/hadith_list_screen.dart';
import 'features/hadith_reader/hadith_chapter_detail_screen.dart';
import 'features/hadith_reader/hadith_chapter_list_screen.dart';
import 'features/hadith_reader/hadith_collection_shelf_screen.dart';
import 'features/more/more_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/progress/progress_screen.dart';
import 'features/quran_browser/quran_browser_screen.dart';
import 'features/quran_browser/surah_screen.dart';
import 'features/qibla/qibla_screen.dart';
import 'features/quran_reader/quran_reader_screen.dart';
import 'features/reading/reading_hub_screen.dart';
import 'features/tasbih/tasbih_screen.dart';
import 'features/zakah/zakah_screen.dart';
import 'features/session/session_screen.dart';
import 'features/settings/about_screen.dart';
import 'features/settings/log_viewer_screen.dart';
import 'features/settings/data_sources_screen.dart';
import 'features/settings/plan_edit_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/today/today_screen.dart';
import 'shared/widgets/app_shell.dart';
import 'package:wird/l10n/gen/app_localizations.dart';
import 'shared/ui/app_icon.dart';
import 'features/shabab/shabab_hub_screen.dart';
import 'features/shabab/shabab_player_screen.dart';

/// Router is Riverpod-provided (rather than a bare top-level constant) so
/// its redirect logic can read the database: no local profile yet always
/// forces `/onboarding`; having one keeps the user out of it.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      final db = ref.read(appDatabaseProvider);
      final hasProfile = (await db.select(db.userProfiles).get()).isNotEmpty;
      final isOnboarding = state.matchedLocation == '/onboarding';

      if (!hasProfile && !isOnboarding) return '/onboarding';
      if (hasProfile && isOnboarding) return '/';
      return null;
    },
    // Friendly not-found screen (Item A5) — never surface the raw
    // GoException text to the user.
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.explore_off_rounded,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context).notFoundTitle,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context).notFoundBody,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => context.go('/'),
                icon: const AppIcon(WirdSymbol.home),
                label: Text(AppLocalizations.of(context).notFoundHome),
              ),
            ],
          ),
        ),
      ),
    ),
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/session',
        builder: (context, state) => const SessionScreen(),
      ),
      GoRoute(
        path: '/read',
        redirect: (context, state) {
          final s = state.uri.queryParameters['surah'];
          if (s == null) return null;
          final n = int.tryParse(s);
          return (n == null || n < 1 || n > 114) ? '/reading' : null;
        },
        builder: (context, state) {
          final surahParam = state.uri.queryParameters['surah'];
          final ayahParam = state.uri.queryParameters['ayah'];
          return QuranReaderScreen(
            // A new /read link must open a fresh reader; without a key the
            // open one was reused and kept its old surah (audit 2026-11-27).
            key: ValueKey(state.uri.query),
            initialSurah: int.tryParse(surahParam ?? ''),
            initialAyah: int.tryParse(ayahParam ?? ''),
          );
        },
      ),
      GoRoute(
        path: '/adhkar/:period',
        builder: (context, state) =>
            AdhkarReaderScreen(period: state.pathParameters['period']!),
      ),
      GoRoute(
        path: '/progress',
        builder: (context, state) => const ProgressScreen(),
      ),
      GoRoute(
        path: '/achievements',
        builder: (context, state) => const AchievementsScreen(),
      ),
      GoRoute(
        path: '/downloads',
        builder: (context, state) => const DownloadsScreen(),
      ),
      GoRoute(
        path: '/library',
        builder: (context, state) => const LibraryScreen(),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => GlobalSearchScreen(
          initialQuery: state.uri.queryParameters['q'] ?? '',
        ),
      ),
      GoRoute(
        path: '/knowledge',
        builder: (context, state) => const KnowledgeLibraryScreen(),
        routes: [
          GoRoute(
            path: 'book/:id',
            redirect: (context, state) =>
                _intParamOr(state, 'id', '/knowledge'),
            builder: (context, state) => BookReaderScreen(
              bookId: int.parse(state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: ':discipline',
            builder: (context, state) =>
                BookListScreen(discipline: state.pathParameters['discipline']!),
          ),
        ],
      ),
      GoRoute(
        path: '/adhan',
        builder: (context, state) => AdhanPlayingScreen(
          salahLabel: state.uri.queryParameters['salah'],
        ),
      ),
      GoRoute(path: '/asma', builder: (context, state) => const AsmaScreen()),
      GoRoute(path: '/qibla', builder: (context, state) => const QiblaScreen()),
      GoRoute(path: '/zakah', builder: (context, state) => const ZakahScreen()),
      GoRoute(
        path: '/bookmarks',
        builder: (context, state) => const BookmarksScreen(),
      ),
      GoRoute(
        path: '/khatmah',
        builder: (context, state) => KhatmahScreen(
          linkStart: state.uri.queryParameters['start'],
          linkDays: state.uri.queryParameters['days'],
        ),
      ),
      GoRoute(
        path: '/tasbih',
        builder: (context, state) => const TasbihScreen(),
      ),
      // Al-Manhaj is a standalone pushed destination reached from the Explore
      // hub and the More/Home cards — no longer a bottom-nav tab (removed the
      // swipe-to-reveal 6th tab per the HIG "don't hide tabs" guidance).
      GoRoute(
        path: '/shabab',
        builder: (context, state) => const ShababHubScreen(),
      ),
      GoRoute(
        path: '/shabab/series/:id',
        builder: (context, state) =>
            ShababSeriesScreen(seriesId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/shabab/watch/:id',
        builder: (context, state) =>
            ShababPlayerScreen(videoId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/almanhaj',
        builder: (context, state) => const AlManhajScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/settings/edit-plan',
        builder: (context, state) => const PlanEditScreen(),
      ),
      // Test build only: absent from production (see core/build_flags.dart).
      if (kTestBuild)
        GoRoute(
          path: '/selftest',
          builder: (context, state) => const SelfTestScreen(),
        ),
      if (kTestBuild)
        GoRoute(
          path: '/selftest/guided',
          builder: (context, state) => const GuidedTestsScreen(),
        ),
      if (kTestBuild)
        GoRoute(
          path: '/selftest/recordings',
          builder: (context, state) => const RecordingSetScreen(),
        ),
      GoRoute(
        path: '/settings/look-feel',
        builder: (context, state) => const LookFeelScreen(),
      ),
      GoRoute(
        path: '/settings/about',
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: '/settings/logs',
        builder: (context, state) => const LogViewerScreen(),
      ),
      GoRoute(
        path: '/settings/data-sources',
        builder: (context, state) => const DataSourcesScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const TodayScreen(),
              ),
            ],
          ),
          // "Read" tab (Wird 2.0): Quran, Hadith and Duas share one tab
          // with a hub landing screen; their route subtrees are unchanged.
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/reading',
                builder: (context, state) => const ReadingHubScreen(),
              ),
              GoRoute(
                path: '/quran',
                builder: (context, state) => const QuranBrowserScreen(),
                routes: [
                  GoRoute(
                    path: ':surah',
                    redirect: (context, state) =>
                        _intParamOr(state, 'surah', '/reading', max: 114),
                    builder: (context, state) => SurahScreen(
                      surahNumber: int.parse(state.pathParameters['surah']!),
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: '/hadith',
                builder: (context, state) =>
                    const HadithCollectionShelfScreen(),
                routes: [
                  GoRoute(
                    path: 'nawawi',
                    builder: (context, state) => const HadithListScreen(),
                    routes: [
                      GoRoute(
                        path: ':id',
                        redirect: (context, state) =>
                            _intParamOr(state, 'id', '/hadith/nawawi', max: 42),
                        builder: (context, state) => HadithDetailScreen(
                          hadithId: int.parse(state.pathParameters['id']!),
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'collections/:collection',
                    redirect: (context, state) => hadithCollections
                            .containsKey(state.pathParameters['collection'])
                        ? null
                        : '/hadith',
                    builder: (context, state) => HadithChapterListScreen(
                      collection: state.pathParameters['collection']!,
                    ),
                    routes: [
                      GoRoute(
                        path: ':chapter',
                        builder: (context, state) => HadithChapterDetailScreen(
                          collection: state.pathParameters['collection']!,
                          chapterNumber: state.pathParameters['chapter']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Duas live under the Read tab since Wird 2.0 (4 tabs);
              // the paths are unchanged so old links keep working.
              GoRoute(
                path: '/duas',
                builder: (context, state) => const DuaCategoriesScreen(),
                routes: [
                  GoRoute(
                    path: 'group/:groupId',
                    builder: (context, state) => DuaGroupScreen(
                      groupId: state.pathParameters['groupId']!,
                    ),
                  ),
                  GoRoute(
                    path: ':categoryId',
                    builder: (context, state) => DuaCategoryScreen(
                      categoryId: state.pathParameters['categoryId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // "Explore" tab: study resources and worship tools. Tab order
          // is Today / Read / Explore / More.
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                builder: (context, state) => const ExploreHubScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/more',
                builder: (context, state) => const MoreScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// Route-level guard for numeric path params: a mistyped or stale link
/// (`/quran/abc`, `/quran/999`) used to throw inside the builder instead of
/// showing anything useful (M26.12). Sends it to [fallback] instead.
String? _intParamOr(GoRouterState state, String name, String fallback,
    {int min = 1, int? max}) {
  final v = int.tryParse(state.pathParameters[name] ?? '');
  if (v == null || v < min || (max != null && v > max)) return fallback;
  return null;
}
