import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/haptics.dart';
import 'peek_preview.dart';

/// Gives a list item the same quick actions three ways, so nobody depends
/// on a hidden gesture:
/// - long-press: the page blurs and a preview card pops up with the actions;
/// - the "⋯" button ([ItemActionsButton]) opens the same card;
/// - screen readers get each action as a custom action.
/// Optional swipe actions: [swipeStart] (swipe from the reading start edge,
/// mirrored automatically in Arabic/Urdu) and [swipeEnd].
class ItemActions extends StatelessWidget {
  const ItemActions({
    super.key,
    required this.child,
    required this.preview,
    required this.actions,
    this.swipeStart,
    this.swipeEnd,
    this.swipeKey,
  });

  final Widget child;
  final Widget preview;
  final List<PeekAction> actions;
  final PeekAction? swipeStart;
  final PeekAction? swipeEnd;
  final Key? swipeKey;

  void open(BuildContext context) => showPeekPreview(context, content: preview, actions: actions);

  @override
  Widget build(BuildContext context) {
    Widget w = GestureDetector(onLongPress: () => open(context), child: child);
    w = Semantics(
      customSemanticsActions: {
        for (final a in actions) CustomSemanticsAction(label: a.label): a.onPressed,
      },
      child: w,
    );
    if (swipeStart == null && swipeEnd == null) return w;
    final scheme = Theme.of(context).colorScheme;
    Widget bg(PeekAction a, AlignmentDirectional align) => Container(
          alignment: align,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(18)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            IconTheme(data: IconThemeData(color: scheme.onPrimaryContainer), child: a.icon),
            const SizedBox(width: 8),
            Text(a.label, style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600)),
          ]),
        );
    return Dismissible(
      key: swipeKey ?? UniqueKey(),
      direction: swipeStart != null && swipeEnd != null
          ? DismissDirection.horizontal
          : (swipeStart != null ? DismissDirection.startToEnd : DismissDirection.endToStart),
      dismissThresholds: const {DismissDirection.startToEnd: 0.3, DismissDirection.endToStart: 0.3},
      background: swipeStart == null ? const SizedBox.shrink() : bg(swipeStart!, AlignmentDirectional.centerStart),
      secondaryBackground: swipeEnd == null ? null : bg(swipeEnd!, AlignmentDirectional.centerEnd),
      // The row never disappears: the swipe just runs the action.
      confirmDismiss: (dir) async {
        final a = dir == DismissDirection.startToEnd ? swipeStart : swipeEnd;
        if (a != null) {
          Haptics.click();
          a.onPressed();
        }
        return false;
      },
      child: w,
    );
  }
}

/// The visible "⋯" button that opens an item's actions.
class ItemActionsButton extends StatelessWidget {
  const ItemActionsButton({super.key, required this.preview, required this.actions});
  final Widget preview;
  final List<PeekAction> actions;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: AppLocalizations.of(context).itemMoreActions,
        icon: const Icon(Icons.more_horiz_rounded),
        onPressed: () => showPeekPreview(context, content: preview, actions: actions),
      );
}
