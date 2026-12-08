import 'package:flutter/material.dart';

/// A colour theme the user can pick in Settings. Wird 2.0: each theme is a
/// small set of light-mode anchors (from the Wird asset pack's design
/// tokens for the default); dark-mode tones are derived from them so every
/// theme gets a matching dark and AMOLED look. All combinations are
/// WCAG-AA checked by test/theme/app_theme_contrast_test.dart.
class WirdPalette {
  const WirdPalette({
    required this.id,
    required this.name,
    required this.primary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.line,
    this.ink = const Color(0xFF1D2B25),
    this.muted = const Color(0xFF5F6D65),
  });

  final String id;
  final String name;

  /// Main action colour (buttons, selected tab). White text sits on it.
  final Color primary;

  /// Champagne-style highlight. Decoration only, never small text.
  final Color accent;

  /// Page background.
  final Color background;

  /// Cards, sheets, bars.
  final Color surface;

  /// Soft tint for chips, selected rows and info panels.
  final Color surfaceAlt;

  /// Hairlines and borders.
  final Color line;

  /// Main and secondary text.
  final Color ink;
  final Color muted;

  static const _night = Color(0xFF0A0F0C);

  // Dark-mode tones, derived so each theme keeps its hue in the dark.
  Color get darkBackground => Color.lerp(primary, _night, 0.86)!;
  Color get darkSurface => Color.lerp(primary, _night, 0.76)!;
  Color get darkSurfaceAlt => Color.lerp(primary, _night, 0.62)!;
  Color get darkLine => Color.lerp(primary, _night, 0.5)!;
  Color get darkPrimary => Color.lerp(primary, Colors.white, 0.58)!;
  Color get darkAccent => Color.lerp(accent, Colors.white, 0.2)!;
  static const darkInk = Color(0xFFF1F3EC);
  static const darkMuted = Color(0xFFB7C2BA);
}

// Default — straight from the Wird asset pack tokens.
const _evergreen = WirdPalette(
  id: 'evergreen',
  name: 'Evergreen & Ivory',
  primary: Color(0xFF174A3A),
  accent: Color(0xFFC5A66A),
  background: Color(0xFFF7F6F0),
  surface: Color(0xFFFFFDF8),
  surfaceAlt: Color(0xFFE9F0E9),
  line: Color(0xFFE1E6DE),
);

const _classic = WirdPalette(
  id: 'classic',
  name: 'Classic Emerald & Gold',
  primary: Color(0xFF1E5A43),
  accent: Color(0xFFC9A961),
  background: Color(0xFFF4EFE3),
  surface: Color(0xFFFBF8F0),
  surfaceAlt: Color(0xFFE8EEDF),
  line: Color(0xFFE3DCCB),
);

const _forest = WirdPalette(
  id: 'forest',
  name: 'Deep Forest & Brass',
  primary: Color(0xFF0F3B2C),
  accent: Color(0xFFB9975A),
  background: Color(0xFFF3F1EA),
  surface: Color(0xFFFCFBF6),
  surfaceAlt: Color(0xFFE4EBE3),
  line: Color(0xFFDDDDD2),
);

const _jade = WirdPalette(
  id: 'jade',
  name: 'Jade & Champagne',
  primary: Color(0xFF17644D),
  accent: Color(0xFFCBB679),
  background: Color(0xFFF2F6EF),
  surface: Color(0xFFFCFDF9),
  surfaceAlt: Color(0xFFDFEDE4),
  line: Color(0xFFDCE5DA),
);

const _midnightEmerald = WirdPalette(
  id: 'midnight_emerald',
  name: 'Midnight Emerald',
  primary: Color(0xFF1F3D2F),
  accent: Color(0xFFD4AF6A),
  background: Color(0xFFFAF7F2),
  surface: Color(0xFFFFFFFF),
  surfaceAlt: Color(0xFFE7EDE8),
  line: Color(0xFFE6E2D9),
);

const _sapphire = WirdPalette(
  id: 'sapphire',
  name: 'Royal Sapphire & Gold',
  primary: Color(0xFF1E405C),
  accent: Color(0xFFC9A961),
  background: Color(0xFFF2F5F8),
  surface: Color(0xFFFFFFFF),
  surfaceAlt: Color(0xFFE2EAF2),
  line: Color(0xFFDDE3EA),
  ink: Color(0xFF1B2833),
  muted: Color(0xFF5B6873),
);

const _ruby = WirdPalette(
  id: 'ruby',
  name: 'Ottoman Ruby & Rose Gold',
  primary: Color(0xFF6B2433),
  accent: Color(0xFFC9A182),
  background: Color(0xFFF8F2F1),
  surface: Color(0xFFFFFCFB),
  surfaceAlt: Color(0xFFF1E3E4),
  line: Color(0xFFEADCDB),
  ink: Color(0xFF2E1D20),
  muted: Color(0xFF6E5B5E),
);

// New in Wird 2.0.
const _sage = WirdPalette(
  id: 'sage',
  name: 'Sage & Paper',
  primary: Color(0xFF3B6450),
  accent: Color(0xFFB89A5E),
  background: Color(0xFFF3F5EF),
  surface: Color(0xFFFFFFFF),
  surfaceAlt: Color(0xFFE2EBE2),
  line: Color(0xFFDDE3D9),
);

const _sand = WirdPalette(
  id: 'sand',
  name: 'Desert Sand',
  primary: Color(0xFF6A4B2B),
  accent: Color(0xFFC5A66A),
  background: Color(0xFFF8F3EA),
  surface: Color(0xFFFFFCF6),
  surfaceAlt: Color(0xFFF0E6D5),
  line: Color(0xFFE8DECD),
  ink: Color(0xFF2B2219),
  muted: Color(0xFF6D6052),
);

const _teal = WirdPalette(
  id: 'teal',
  name: 'Ocean Teal',
  primary: Color(0xFF12565C),
  accent: Color(0xFFC5A66A),
  background: Color(0xFFF1F6F6),
  surface: Color(0xFFFFFFFF),
  surfaceAlt: Color(0xFFDDEDEC),
  line: Color(0xFFD8E4E3),
  ink: Color(0xFF16292A),
  muted: Color(0xFF566B6C),
);

const _plum = WirdPalette(
  id: 'plum',
  name: 'Dusk Plum',
  primary: Color(0xFF4A2F55),
  accent: Color(0xFFC8A979),
  background: Color(0xFFF6F3F7),
  surface: Color(0xFFFFFFFF),
  surfaceAlt: Color(0xFFEAE2EE),
  line: Color(0xFFE3DCE6),
  ink: Color(0xFF241B28),
  muted: Color(0xFF65586A),
);

const wirdPalettes = <WirdPalette>[
  _evergreen,
  _classic,
  _forest,
  _jade,
  _midnightEmerald,
  _sage,
  _teal,
  _sapphire,
  _sand,
  _ruby,
  _plum,
];
const defaultPalette = _evergreen;

WirdPalette paletteById(String? id) =>
    wirdPalettes.firstWhere((p) => p.id == id, orElse: () => defaultPalette);
