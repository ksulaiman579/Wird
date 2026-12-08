import 'package:flutter/material.dart';

/// Soft grey placeholder rows shown while content loads, instead of a
/// spinner (Look & feel polish). Fits whatever space it is given: a few
/// rows on a full screen, one thin bar in a small box. Pulses gently unless
/// the user asked for reduced motion.
class LoadingSkeleton extends StatefulWidget {
  const LoadingSkeleton({super.key});

  @override
  State<LoadingSkeleton> createState() => _LoadingSkeletonState();
}

class _LoadingSkeletonState extends State<LoadingSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final base = Theme.of(context).colorScheme.onSurface;
    return Semantics(
      label: MaterialLocalizations.of(context).refreshIndicatorSemanticLabel,
      child: LayoutBuilder(builder: (context, box) {
        final h = box.maxHeight.isFinite ? box.maxHeight : 260.0;
        final rows = h < 60 ? 1 : (h < 140 ? 2 : (h ~/ 70).clamp(2, 6));
        Widget bar(double widthFactor, double height) => FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: widthFactor,
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  color: base.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
        final content = Padding(
          padding: EdgeInsets.all(h < 60 ? 4 : 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < rows; i++) ...[
                if (i > 0) const SizedBox(height: 12),
                bar(i.isEven ? 1.0 : 0.7, h < 60 ? 10 : 42),
              ],
            ],
          ),
        );
        final clipped = ClipRect(child: SingleChildScrollView(physics: const NeverScrollableScrollPhysics(), child: content));
        if (reduce) return clipped;
        return FadeTransition(opacity: Tween(begin: 0.55, end: 1.0).animate(_c), child: clipped);
      }),
    );
  }
}
