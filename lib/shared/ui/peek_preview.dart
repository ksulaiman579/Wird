import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../core/haptics.dart';
import '../../core/look_feel.dart';

/// One quick action on a [showPeekPreview] card.
class PeekAction {
  const PeekAction(this.icon, this.label, this.onPressed);
  final Widget icon;
  final String label;
  final VoidCallback onPressed;
}

/// Long-press preview, like iPhone "peek": the screen behind blurs and a
/// raised card pops up with the item and a few quick actions. Tap outside
/// to close. With reduced motion the card just appears.
Future<void> showPeekPreview(
  BuildContext context, {
  required Widget content,
  List<PeekAction> actions = const [],
}) {
  Haptics.press();
  final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  final blur = LookFeelScope.blurOf(context);
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.25),
    transitionDuration: Duration(milliseconds: reduce ? 0 : 220),
    pageBuilder: (ctx, _, _) {
      final theme = Theme.of(ctx);
      return SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Material(
              color: theme.colorScheme.surfaceContainerLowest,
              elevation: 12,
              shadowColor: Colors.black54,
              borderRadius: BorderRadius.circular(22),
              clipBehavior: Clip.antiAlias,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(padding: const EdgeInsets.all(20), child: content),
                    for (final a in actions) ...[
                      const Divider(height: 1),
                      ListTile(
                        leading: a.icon,
                        title: Text(a.label),
                        onTap: () {
                          Navigator.of(ctx).pop();
                          a.onPressed();
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (ctx, anim, _, child) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutBack);
      return BackdropFilter(
        enabled: blur,
        filter: ImageFilter.blur(
          sigmaX: 8 * anim.value,
          sigmaY: 8 * anim.value,
        ),
        child: FadeTransition(
          opacity: anim,
          child: ScaleTransition(
            scale: Tween(begin: 0.92, end: 1.0).animate(curved),
            child: child,
          ),
        ),
      );
    },
  );
}
