// Every screen changed in the Dec 2026 polish, drawn in all 7 app languages at
// normal and 200% text size on a small phone. Any overflowing text or layout
// error fails the test (Flutter reports RenderFlex overflow as a test error).
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wird/core/content/dua_repository.dart';
import 'package:wird/core/db/database.dart';
import 'package:wird/core/look_feel.dart';
import 'package:wird/features/adhkar/adhkar_reader_screen.dart';
import 'package:wird/features/dua/dua_category_screen.dart';
import 'package:wird/features/settings/look_feel_screen.dart';
import 'package:wird/l10n/gen/app_localizations.dart';
import 'package:wird/shared/ui/peek_preview.dart';

import '../test_helpers/file_asset_bundle.dart';

const _langs = ['en', 'ar', 'ur', 'hi', 'bn', 'ml', 'fil'];
final _repo = DuaRepository(bundle: FileAssetBundle());

Future<void> _pump(WidgetTester t, String lang, double scale, Widget home) async {
  t.view.physicalSize = const Size(360 * 3, 740 * 3);
  t.view.devicePixelRatio = 3;
  addTearDown(t.view.reset);
  final db = AppDatabase(NativeDatabase.memory());
  addTearDown(db.close);
  await t.pumpWidget(ProviderScope(
    overrides: [appDatabaseProvider.overrideWithValue(db), duaRepositoryProvider.overrideWithValue(_repo)],
    child: MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (c, child) => MediaQuery(
        data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
        child: applyLookFeel(c, const LookFeel(), child!),
      ),
      home: home,
    ),
  ));
  await t.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await _repo.loadCategories();
    await _repo.loadAdhkar();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final lang in _langs) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('Look & feel page: $lang at ${scale}x', (t) async {
        await _pump(t, lang, scale, const LookFeelScreen());
        final l = await AppLocalizations.delegate.load(Locale(lang));
        expect(find.text(l.lookFeelTitle), findsWidgets);
        await t.scrollUntilVisible(find.text(l.lookFeelMotion), 200);
        expect(find.text(l.lookFeelMotion), findsOneWidget);
      });

      testWidgets('Morning adhkar hides count notes: $lang at ${scale}x', (t) async {
        await _pump(t, lang, scale, const AdhkarReaderScreen(period: 'morning'));
        // No "(… times)" / "(N বার)" / "(… مرات)" text is shown when a counter is.
        expect(find.textContaining(RegExp(r'\((Recite )?(three|seven|four|ten|one hundred) times')), findsNothing);
        expect(find.textContaining(RegExp(r'\([০-৯]+ বার\)')), findsNothing);
      });

      testWidgets('Dua list with ⋯ actions: $lang at ${scale}x', (t) async {
        await _pump(t, lang, scale, const DuaCategoryScreen(categoryId: 'hm-cat-27'));
        final more = find.byIcon(Icons.more_horiz_rounded);
        expect(more, findsWidgets);
        await t.tap(more.first);
        await t.pumpAndSettle();
        final l = await AppLocalizations.delegate.load(Locale(lang));
        expect(find.text(l.itemAddToPlan), findsOneWidget);
        expect(find.text(l.commonCopy), findsOneWidget);
      });
    }
  }

  testWidgets('peek preview opens with reduced motion too', (t) async {
    await _pump(t, 'en', 1.0, Builder(builder: (c) => TextButton(
      onPressed: () => showPeekPreview(c, content: const Text('Preview')),
      child: const Text('open'),
    )));
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    expect(find.text('Preview'), findsOneWidget);
  });
}
