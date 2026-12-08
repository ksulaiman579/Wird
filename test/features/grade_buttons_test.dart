import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/db/database.dart';
import 'package:wird/core/srs/sm2_scheduler.dart';
import 'package:wird/features/session/review_flow.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

// W2-003: the four grade buttons must all render (no clipping), call back
// with the right grade, and show the scheduler's real next date.
const _review = SrsItem(
  id: 1,
  contentType: 'quran',
  contentKey: 'q:1:1-2',
  orderIndex: 0,
  wordCount: 8,
  status: 'review',
  easeFactor: 2.5,
  intervalDays: 7,
  repetitions: 1,
  learningStep: 0,
);

Future<void> _pump(WidgetTester t, void Function(Grade) onGrade,
    {Locale locale = const Locale('en'), double scale = 1}) async {
  await t.pumpWidget(MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(
          size: const Size(360, 800), textScaler: TextScaler.linear(scale)),
      child: Scaffold(
        body: Align(
          alignment: Alignment.bottomCenter,
          child: GradeButtons(item: _review, onGrade: onGrade),
        ),
      ),
    ),
  ));
  await t.pumpAndSettle();
}

void main() {
  testWidgets('each button reports its own grade', (t) async {
    final got = <Grade>[];
    await _pump(t, got.add);
    for (final label in ['Again', 'Hard', 'Good', 'Easy']) {
      await t.tap(find.text(label));
    }
    expect(got, [Grade.again, Grade.hard, Grade.good, Grade.easy]);
  });

  testWidgets('shows the scheduler next date for each grade', (t) async {
    await _pump(t, (_) {});
    final now = DateTime.now();
    const state = Sm2State(
        status: ItemStatus.review,
        easeFactor: 2.5,
        intervalDays: 7,
        repetitions: 1);
    for (final g in Grade.values) {
      final due = schedule(state, g, now).dueDate!;
      final days = DateTime(due.year, due.month, due.day)
          .difference(DateTime(now.year, now.month, now.day))
          .inDays;
      final text = days <= 0
          ? 'Again today'
          : (days == 1 ? 'Next in 1 day' : 'Next in $days days');
      expect(find.text(text), findsWidgets, reason: '$g');
    }
  });

  for (final loc in AppLocalizations.supportedLocales) {
    testWidgets('no overflow at 200% text in ${loc.languageCode}', (t) async {
      await _pump(t, (_) {}, locale: loc, scale: 2);
      expect(t.takeException(), isNull);
    });
  }
}
