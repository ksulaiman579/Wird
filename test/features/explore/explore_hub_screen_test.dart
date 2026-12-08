import 'package:wird/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wird/features/explore/explore_hub_screen.dart';

void main() {
  testWidgets('Explore shows study, dhikr and calculator sections, no duas',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ExploreHubScreen(),
      ),
    );

    expect(find.text('Study & Reference'), findsOneWidget);
    expect(find.text('Knowledge Library'), findsOneWidget);
    // Duas and adhkar moved to the Read tab in Wird 2.0.
    expect(find.text('Duas & Adhkar'), findsNothing);
    expect(find.text('Dua Collections'), findsNothing);

    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text("Find the direction to the Ka'bah"), findsOneWidget);
  });
}
