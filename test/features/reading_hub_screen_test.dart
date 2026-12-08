import 'package:wird/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:wird/features/reading/reading_hub_screen.dart';

GoRouter _hubRouter() => GoRouter(routes: [
      GoRoute(path: '/', builder: (context, state) => const ReadingHubScreen()),
      GoRoute(path: '/quran', builder: (context, state) => const Text('QURAN')),
      GoRoute(path: '/hadith', builder: (context, state) => const Text('HADITH')),
      GoRoute(path: '/duas', builder: (context, state) => const Text('DUAS')),
      GoRoute(path: '/read', builder: (context, state) => const Text('READER')),
      GoRoute(
          path: '/session', builder: (context, state) => const Text('SESSION')),
    ]);

void main() {
  testWidgets('Read hub links to the Quran, Hadith and Duas subtrees',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final router = _hubRouter();
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(child: MaterialApp.router(localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, routerConfig: router)),
    );
    await tester.pumpAndSettle();

    // First boot (no persisted last-read): the reading card invites a
    // fresh start, not a resume (Item 1.10).
    expect(find.text('Start Reading'), findsOneWidget);
    expect(find.text('Continue Reading'), findsNothing);

    await tester.tap(find.text('Quran'));
    await tester.pumpAndSettle();
    expect(find.text('QURAN'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hadith'));
    await tester.pumpAndSettle();
    expect(find.text('HADITH'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Duas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Duas'));
    await tester.pumpAndSettle();
    expect(find.text('DUAS'), findsOneWidget);
  });

  testWidgets('shows Continue Reading once a read has been persisted',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'quran_reader_prefs':
          '{"lastSurah":2,"lastAyah":5,"hasReadBefore":true}',
    });
    final router = _hubRouter();
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(child: MaterialApp.router(localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, routerConfig: router)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Continue Reading'), findsOneWidget);
    expect(find.text('Start Reading'), findsNothing);
  });
}
