import '../../shared/ui/loading_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/db/database.dart';
import '../../core/l10n/reading_locale.dart';
import '../../core/srs/sm2_scheduler.dart' show Grade, schedule;
import 'session_controller.dart' show sm2StateOf;
import '../../core/theme/app_theme.dart';
import 'session_content_provider.dart';
import '../../core/haptics.dart';
import '../quran_reader/reader_prefs.dart';
import '../quran_reader/tajweed_formatter.dart';
import '../../shared/ui/state_view.dart';

/// The Sabqi/Manzil review flow: a prompt (the item's surah:ayah label,
/// hadith title, or dua occasion) with the text hidden, a Reveal button,
/// then Again/Hard/Good/Easy grading — each grade gives haptic feedback,
/// per the plan's "haptic feedback on counters/grades" design guardrail.
class ReviewFlow extends ConsumerStatefulWidget {
  const ReviewFlow({super.key, required this.item, required this.onGraded});

  final SrsItem item;
  final void Function(Grade grade) onGraded;

  @override
  ConsumerState<ReviewFlow> createState() => _ReviewFlowState();
}

class _ReviewFlowState extends ConsumerState<ReviewFlow> {
  bool _revealed = false;

  void _grade(Grade grade) {
    Haptics.impact();
    widget.onGraded(grade);
  }

  @override
  Widget build(BuildContext context) {
    final contentAsync = ref.watch(
      sessionItemContentProvider((
        widget.item.contentType,
        widget.item.contentKey,
      )),
    );

    return contentAsync.when(
      loading: () => const LoadingSkeleton(),
      error: (error, stack) => StateView(
        kind: StateKind.error,
        message: AppLocalizations.of(context).commonFailedToLoad('$error'),
      ),
      data: (content) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(content.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: _revealed
                    ? _RevealedContent(content: content)
                    : const _HiddenPrompt(),
              ),
            ),
            if (!_revealed)
              FilledButton(
                onPressed: () => setState(() => _revealed = true),
                child: Text(AppLocalizations.of(context).sessionReveal),
              )
            else
              GradeButtons(item: widget.item, onGrade: _grade),
          ],
        ),
      ),
    );
  }
}

class _HiddenPrompt extends StatelessWidget {
  const _HiddenPrompt();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        AppLocalizations.of(context).sessionRecallThenReveal,
        style: Theme.of(context).textTheme.bodyMedium,
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _RevealedContent extends ConsumerWidget {
  const _RevealedContent({required this.content});

  final SessionItemContent content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Apply the reader's Tajweed highlighting here too, so the coloring is
    // consistent across surfaces (Item A2). Honors the same `showTajweed`
    // pref, so it's a no-op unless the reader has it enabled. When disabled,
    // format() returns a plain span in the same Uthmani style as before.
    final prefs = ref.watch(readerPrefsProvider).value;
    final showTajweed = prefs?.showTajweed ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < content.arabicSegments.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text.rich(
                    TajweedTextFormatter.format(
                      content.arabicSegments[i],
                      fontSize: quranTextStyle.fontSize ?? 26,
                      baseColor: quranTextStyle.color,
                      height: quranTextStyle.height ?? 2.0,
                      enabled: showTajweed,
                    ),
                  ),
                ),
                if (showLatinReadingAids(Localizations.localeOf(context))) ...[
                  const SizedBox(height: 8),
                  Text(content.translationSegments[i]),
                ],
              ],
            ),
          ),
        if (content.meaningNote != null)
          Text(
            content.meaningNote!,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
          ),
      ],
    );
  }
}

/// Again / Hard / Good / Easy as a 2×2 grid (W2-003). The old single row
/// split the width four ways, so longer words or large text clipped the
/// outer buttons. Each button says in plain words what it means and when
/// the passage will come back, using the real scheduler.
class GradeButtons extends StatelessWidget {
  const GradeButtons({super.key, required this.item, required this.onGrade});

  final SrsItem item;
  final void Function(Grade grade) onGrade;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final now = DateTime.now();
    final state = sm2StateOf(item);
    final today = DateTime(now.year, now.month, now.day);
    String next(Grade g) {
      final due = schedule(state, g, now).dueDate;
      final days = due == null
          ? 0
          : DateTime(due.year, due.month, due.day).difference(today).inDays;
      return days <= 0 ? l.gradeNextToday : l.gradeNextDays(days);
    }

    Widget tile(Grade g, String label, String hint, {bool primary = false}) {
      final scheme = Theme.of(context).colorScheme;
      final fg = primary ? scheme.onPrimary : scheme.onSurface;
      final child = Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              hint,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: fg.withValues(alpha: 0.85),
              ),
            ),
            Text(
              next(g),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: fg.withValues(alpha: 0.75),
              ),
            ),
          ],
        ),
      );
      final style = ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(0, 64)),
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      );
      return Expanded(
        child: primary
            ? FilledButton(
                style: style,
                onPressed: () => onGrade(g),
                child: child,
              )
            : OutlinedButton(
                style: style,
                onPressed: () => onGrade(g),
                child: child,
              ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              tile(Grade.again, l.gradeAgain, l.gradeAgainHint),
              const SizedBox(width: 8),
              tile(Grade.hard, l.gradeHard, l.gradeHardHint),
            ],
          ),
        ),
        const SizedBox(height: 8),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              tile(Grade.good, l.gradeGood, l.gradeGoodHint, primary: true),
              const SizedBox(width: 8),
              tile(Grade.easy, l.gradeEasy, l.gradeEasyHint),
            ],
          ),
        ),
      ],
    );
  }
}
