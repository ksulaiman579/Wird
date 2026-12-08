import 'package:flutter/material.dart';

import '../glass/glass_card.dart';
import 'app_icon.dart';
import 'wird_art.dart';
import 'wird_icons.dart';

/// The tile used on hub pages (Explore, More, Library). Wird 2.0: the
/// whole tile is the button — icon, title and a short description — no
/// separate call-to-action or ornaments. [ctaLabel] is kept as the
/// screen-reader hint.
class HubCard extends StatelessWidget {
  const HubCard({
    super.key,
    required this.glyph,
    required this.title,
    required this.description,
    required this.ctaLabel,
    required this.onTap,
    this.symbol,
    this.art,
  });

  /// Asset-pack illustration (path under `assets/wird/art/`), shown
  /// instead of the small icon tile when given.
  final String? art;

  /// Explicit icon; when null the icon is picked from [glyph].
  final WirdSymbol? symbol;
  final WirdGlyph glyph;
  final String title;
  final String description;
  final String ctaLabel;
  final VoidCallback onTap;

  /// The asset-pack icon for each older glyph; scale (Zakah) has none in
  /// the pack, so it keeps the drawn glyph.
  static WirdSymbol? _symbolFor(WirdGlyph g) => switch (g) {
    WirdGlyph.book => WirdSymbol.quran,
    WirdGlyph.minaret => WirdSymbol.mihrab,
    WirdGlyph.compass => WirdSymbol.qibla,
    WirdGlyph.misbaha => WirdSymbol.tasbih,
    WirdGlyph.scroll => WirdSymbol.bookText,
    WirdGlyph.palms => WirdSymbol.duas,
    WirdGlyph.scale => WirdSymbol.zakah,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final symbol = this.symbol ?? _symbolFor(glyph);
    return Semantics(
      button: true,
      hint: ctaLabel,
      child: GlassCard(
        enableBlur: false,
        padding: const EdgeInsets.all(16),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Art sits on the same soft disc on every card, so pictures
            // drawn at different scales still read as one set.
            if (art != null)
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer.withValues(alpha: 0.55),
                  shape: BoxShape.circle,
                ),
                child: WirdArt(art!, size: 42),
              )
            else
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: symbol != null
                    ? AppIcon(symbol, size: 24)
                    : WirdIcon(glyph, size: 26, color: scheme.primary),
              ),
            const SizedBox(height: 12),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              description,
              // No line cap: grid rows grow to fit, so long translations
              // (Malayalam) aren't cut off (audit D6, 2026-11-27).
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// Lays [children] out as the renders' 2-column hub grid.
class HubCardGrid extends StatelessWidget {
  /// Two cards per row. Each row is as tall as its taller card, so long
  /// translations, tall scripts (Urdu Nastaliq) and 200% text never clip.
  /// [mainAxisExtent] is kept for older callers and now only sets a
  /// minimum height.
  const HubCardGrid({super.key, required this.children, this.mainAxisExtent});

  final List<Widget> children;
  final double? mainAxisExtent;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += 2) {
      if (i > 0) rows.add(const SizedBox(height: 12));
      rows.add(
        IntrinsicHeight(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: mainAxisExtent ?? 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              // An odd last card takes the full width instead of leaving
              // an empty hole beside it.
              children: [
                Expanded(child: children[i]),
                if (i + 1 < children.length) ...[
                  const SizedBox(width: 12),
                  Expanded(child: children[i + 1]),
                ],
              ],
            ),
          ),
        ),
      );
    }
    return Column(mainAxisSize: MainAxisSize.min, children: rows);
  }
}
