import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../core/look_feel.dart';
import '../../core/theme/app_theme.dart';
import '../../core/haptics.dart';

/// The app's bottom navigation bar (Wird 2.0): page-coloured bar with a
/// hairline on top; the selected tab gets a soft pill behind its icon and
/// the primary colour. Unlike Material's
/// [NavigationBar] (which spreads a fixed destination count evenly), this
/// lays destinations out at a fixed width so that at most
/// [visibleDestinationCount] are on screen at once — extra destinations
/// (Al-Manhaj, per the M23 nav decision) sit just past the trailing edge,
/// reachable by pressing and swiping the bar horizontally. No scrollbar is
/// shown; a light haptic fires when the scroll settles.
class GlassNavBar extends StatefulWidget {
  const GlassNavBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
    this.visibleDestinationCount = 5,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavigationDestination> destinations;

  /// How many destinations fit on screen before the row overflows into
  /// swipe-to-reveal territory. Has no visual effect once
  /// `destinations.length <= visibleDestinationCount` — every tab already
  /// fits, so the row simply doesn't scroll.
  final int visibleDestinationCount;

  @override
  State<GlassNavBar> createState() => _GlassNavBarState();
}

class _GlassNavBarState extends State<GlassNavBar> {
  final _controller = ScrollController();

  @override
  void didUpdateWidget(GlassNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _scrollToSelected();
    }
  }

  void _scrollToSelected() {
    if (!_controller.hasClients) return;
    final itemWidth = _controller.position.viewportDimension /
        widget.visibleDestinationCount.clamp(1, widget.destinations.length);
    final targetLeft = widget.selectedIndex * itemWidth;
    final targetRight = targetLeft + itemWidth;
    final viewStart = _controller.offset;
    final viewEnd = viewStart + _controller.position.viewportDimension;
    if (targetLeft < viewStart) {
      _controller.animateTo(targetLeft, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    } else if (targetRight > viewEnd) {
      _controller.animateTo(
        (targetRight - _controller.position.viewportDimension).clamp(0, _controller.position.maxScrollExtent),
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glass = theme.extension<GlassTheme>() ?? GlassTheme.light;
    final visibleCount = widget.visibleDestinationCount.clamp(1, widget.destinations.length);

    final frosted = LookFeelScope.blurOf(context);
    final bar = Container(
      decoration: BoxDecoration(
        // Frosted: translucent so content scrolling underneath shows through
        // softly. Solid when blur is off (Look & feel, or reduced motion).
        color: frosted ? glass.barColor.withValues(alpha: 0.72) : glass.barColor,
        border: Border(top: BorderSide(color: glass.borderColor)),
      ),
      height: 72 + MediaQuery.paddingOf(context).bottom,
      child: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = constraints.maxWidth / visibleCount;
            return NotificationListener<ScrollEndNotification>(
              onNotification: (_) {
                Haptics.selection();
                return false;
              },
              child: ScrollConfiguration(
                behavior: const _NoScrollbarBehavior(),
                child: SingleChildScrollView(
                  controller: _controller,
                  scrollDirection: Axis.horizontal,
                  physics: const ClampingScrollPhysics(),
                  child: Row(
                    children: [
                      for (var i = 0; i < widget.destinations.length; i++)
                        SizedBox(
                          width: itemWidth,
                          child: _NavItem(
                            destination: widget.destinations[i],
                            selected: i == widget.selectedIndex,
                            selectedColor: glass.barSelected,
                            idleColor: theme.colorScheme.onSurfaceVariant,
                            pill: theme.colorScheme.primaryContainer,
                            onTap: () => widget.onDestinationSelected(i),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
    if (!frosted) return bar;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: bar,
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.destination,
    required this.selected,
    required this.selectedColor,
    required this.idleColor,
    required this.pill,
    required this.onTap,
  });

  final NavigationDestination destination;
  final bool selected;
  final Color selectedColor;
  final Color idleColor;
  final Color pill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? selectedColor : idleColor;
    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
              decoration: BoxDecoration(
                color: selected ? pill : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: IconTheme(
                data: IconThemeData(color: color, size: 24),
                child: selected
                    ? (destination.selectedIcon ?? destination.icon)
                    : destination.icon,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              destination.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              // The bar has a fixed height; cap the scale so labels at
              // 200% system text stay whole (WQA-035).
              textScaler: MediaQuery.textScalerOf(context)
                  .clamp(maxScaleFactor: 1.3),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Suppresses the platform scrollbar on the nav bar's horizontal scroll —
/// the design spec calls for "just the icons", swipe-to-reveal without a
/// visible scroll affordance.
class _NoScrollbarBehavior extends ScrollBehavior {
  const _NoScrollbarBehavior();

  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails details) => child;
}
