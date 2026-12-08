import 'package:wird/l10n/gen/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:wird/core/db/database.dart';
import 'package:wird/features/onboarding/onboarding_screen.dart';

void main() {
  testWidgets(
      'first setup screen shows the offline note inline, with no popup '
      '(WQA-012)', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: OnboardingScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.textContaining('fully offline'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Welcome — a quick note'), findsNothing);
  });
}
