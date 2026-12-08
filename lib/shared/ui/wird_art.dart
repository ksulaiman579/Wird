import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Decorative artwork from the Wird 2.0 asset pack (`assets/wird/art/`).
/// [path] is relative to that folder without `.svg`, e.g. `states/offline_state`.
///
/// The pack is drawn in the Evergreen palette. Green shades are shifted to
/// the current theme's primary hue so the art follows all colour themes;
/// gold, ivory and white stay as drawn. In dark mode the art is unchanged
/// apart from that hue shift (it is designed with its own dark surfaces).
///
/// Art is decoration only: never live data, never religious text. It is
/// hidden from screen readers unless [semanticLabel] is given.
class WirdArt extends StatelessWidget {
  const WirdArt(
    this.path, {
    super.key,
    this.size,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.semanticLabel,
  });

  final String path;
  final double? size;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return SvgPicture.asset(
      'assets/wird/art/$path.svg',
      width: width ?? size,
      height: height ?? size,
      fit: fit,
      colorMapper: HueShiftMapper(primary),
      excludeFromSemantics: semanticLabel == null,
      semanticsLabel: semanticLabel,
    );
  }
}

/// Moves green colours (the pack's brand hue) onto [target]'s hue.
class HueShiftMapper extends ColorMapper {
  const HueShiftMapper(this.target);

  final Color target;

  /// Evergreen's hue; within ±45° of it counts as "brand green".
  static const double _brandHue = 160;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    final hsl = HSLColor.fromColor(color);
    final t = HSLColor.fromColor(target);
    final d = (hsl.hue - _brandHue).abs();
    if (hsl.saturation < 0.06 || (d > 45 && d < 315)) return color;
    // Already the brand hue: nothing to do (Evergreen palettes).
    if ((t.hue - _brandHue).abs() < 8) return color;
    final sat = (hsl.saturation * (t.saturation / 0.52)).clamp(0.0, 1.0);
    return hsl.withHue(t.hue).withSaturation(sat).toColor();
  }

  @override
  bool operator ==(Object other) =>
      other is HueShiftMapper && other.target == target;

  @override
  int get hashCode => target.hashCode;
}
