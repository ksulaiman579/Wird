import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:go_router/go_router.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/theme/app_theme.dart';
import '../ui/app_icon.dart';

/// The Today tab's header (Wird 2.0): the Wird mark and name on the start
/// side, search and settings on the end side, on the plain page colour.
class WirdHomeHeader extends StatelessWidget implements PreferredSizeWidget {
  const WirdHomeHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glass = theme.extension<GlassTheme>() ?? GlassTheme.light;
    final l = AppLocalizations.of(context);
    final fg = glass.barForeground;

    return AppBar(
      backgroundColor: glass.barColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: theme.brightness == Brightness.light
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      titleSpacing: WirdSpace.lg,
      title: Row(
        children: [
          const WirdLogo(size: 30),
          const SizedBox(width: WirdSpace.sm),
          ExcludeSemantics(
            child: Text(
              'WIRD',
              style: TextStyle(
                fontFamily: wirdUiFont,
                fontWeight: FontWeight.w700,
                fontSize: 18,
                letterSpacing: 2.4,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: l.searchTitle,
          icon: AppIcon(WirdSymbol.search, color: fg),
          onPressed: () => context.push('/search'),
        ),
        IconButton(
          tooltip: l.headerProfileTooltip,
          icon: AppIcon(WirdSymbol.settings, color: fg),
          onPressed: () => context.push('/settings'),
        ),
        const SizedBox(width: WirdSpace.xs),
      ],
    );
  }
}
