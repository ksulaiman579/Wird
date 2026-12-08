
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;

import '../../core/theme/app_theme.dart';

/// The app bar (Wird 2.0): the page colour with ink title/icons and a
/// hairline underneath, so the content, not the chrome, carries the screen.
class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.centerTitle = false,
    this.largeTitleScroll,
  });

  /// iPhone-style large title: when set, the list shows the title big at its
  /// top (see [LargeTitle]) and the bar's small title fades in as it scrolls away.
  final ScrollController? largeTitleScroll;

  final Widget? title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final glass = Theme.of(context).extension<GlassTheme>() ?? GlassTheme.light;

    return Container(
      decoration: BoxDecoration(
        color: glass.barColor,
        border: Border(bottom: BorderSide(color: glass.borderColor)),
      ),
      child: AppBar(
        title: largeTitleScroll == null || title == null
            ? title
            : _FadeInTitle(controller: largeTitleScroll!, child: title!),
        actions: actions,
        leading: leading,
        centerTitle: centerTitle,
        backgroundColor: Colors.transparent,
        foregroundColor: glass.barForeground,
        iconTheme: IconThemeData(color: glass.barForeground),
        actionsIconTheme: IconThemeData(color: glass.barForeground),
        titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: glass.barForeground,
            ),
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: Theme.of(context).brightness == Brightness.light
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
      ),
    );
  }
}

class _FadeInTitle extends StatelessWidget {
  const _FadeInTitle({required this.controller, required this.child});
  final ScrollController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final off = controller.hasClients && controller.positions.length == 1 ? controller.offset : 0.0;
          final t = ((off - 20) / 36).clamp(0.0, 1.0);
          return Opacity(opacity: t, child: child);
        },
      );
}

/// The big title at the top of a list whose [GlassAppBar] has a
/// largeTitleScroll. It scrolls away with the content.
class LargeTitle extends StatelessWidget {
  const LargeTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Semantics(
          header: true,
          child: Text(text,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
        ),
      );
}
