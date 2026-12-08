import 'package:wird/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/db/database.dart';
import 'package:go_router/go_router.dart';

import 'package:wird/features/settings/about_screen.dart';
import 'package:wird/features/settings/data_sources_screen.dart';

void main() {
  testWidgets(
      'About screen is essentials-only: manhaj statement, license, '
      'collapsed credits, and a link to full data sources', (tester) async {
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (context, state) => const AboutScreen()),
      GoRoute(
        path: '/settings/data-sources',
        builder: (context, state) => const DataSourcesScreen(),
      ),
    ]);
    addTearDown(router.dispose);

    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
      child: MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Our foundation'), findsOneWidget);
    expect(find.textContaining("Ahlus Sunnah wal Jama'ah"), findsOneWidget);
    expect(find.textContaining('Salaf'), findsOneWidget);
    expect(find.text('License'), findsOneWidget);
    expect(find.textContaining('GNU General Public License'), findsOneWidget);
    // Support card sits at the end of About while Al-Manhaj is hidden.
    expect(find.text('Support this project', skipOffstage: false), findsOneWidget);

    // Credits are collapsed by default — the full DATA_SOURCES.md dump no
    // longer lives inline here either (moved to DataSourcesScreen).
    expect(find.text('Credits & acknowledgements'), findsOneWidget);
    expect(find.text('fawazahmed0 / quran-api & hadith-api'), findsNothing);
    expect(find.textContaining('## Quran text'), findsNothing);

    await tester.tap(find.text('Credits & acknowledgements'));
    await tester.pumpAndSettle();
    expect(find.text('fawazahmed0 / quran-api & hadith-api'), findsOneWidget);
    expect(find.text('Tanzil.net'), findsOneWidget);

    await tester.ensureVisible(find.text('Data sources & full licenses'));
    await tester.tap(find.text('Data sources & full licenses'));
    await tester.pumpAndSettle();
    // Readable, grouped sources — not the raw markdown (Wird 2.0).
    expect(find.textContaining('Tap a source to open its site'), findsOneWidget);
    expect(find.textContaining('## Quran text'), findsNothing);
  });
}
