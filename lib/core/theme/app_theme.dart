import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'palette.dart';

/// Available theme modes. `amoled` is a dark variant with a pure-black
/// background for OLED screens; distinct from Flutter's [ThemeMode] which
/// only knows light/dark/system.
enum AppThemeMode { system, light, dark, amoled }

/// Spacing scale (Wird 2.0 design tokens).
abstract final class WirdSpace {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
}

/// Corner radii (Wird 2.0 design tokens).
abstract final class WirdRadius {
  static const control = 12.0;
  static const card = 16.0;
  static const sheet = 24.0;

  /// Hero cards and feature panels (pack token `lg` 22).
  static const hero = 22.0;

  /// Pills and chips.
  static const pill = 999.0;
}

/// Surface tokens shared by the widgets in `lib/shared/glass/`. The name is
/// kept from the earlier glass look so the ~40 screens using the kit don't
/// change; since Wird 2.0 the surfaces are flat and tonal (no blur).
class GlassTheme extends ThemeExtension<GlassTheme> {
  const GlassTheme({
    required this.blurSigma,
    required this.fillColor,
    required this.borderColor,
    required this.borderWidth,
    required this.cardRadius,
    required this.backgroundGradient,
    required this.chromeColor,
    required this.chromeForeground,
    required this.cardShadow,
    required this.barColor,
    required this.barForeground,
    required this.barSelected,
    required this.accent,
  });

  /// Blur for [BackdropFilter]. Zero (the Wird 2.0 default) skips it.
  final double blurSigma;

  /// Card fill.
  final Color fillColor;

  /// Card hairline.
  final Color borderColor;
  final double borderWidth;
  final double cardRadius;

  /// Page background (two stops; equal for a flat page).
  final List<Color> backgroundGradient;

  /// Solid emphasis band — audio player bars and similar.
  final Color chromeColor;

  /// Text/icons on [chromeColor].
  final Color chromeForeground;

  final List<BoxShadow> cardShadow;

  /// App bar and bottom tab bar.
  final Color barColor;

  /// Titles, icons and unselected tab labels on [barColor].
  final Color barForeground;

  /// Selected tab colour on [barColor].
  final Color barSelected;

  /// Decorative highlight (champagne). Not for small text.
  final Color accent;

  static GlassTheme lightFor(WirdPalette p) => GlassTheme(
    blurSigma: 0,
    fillColor: p.surface,
    borderColor: p.line,
    borderWidth: 1,
    cardRadius: WirdRadius.card,
    backgroundGradient: [p.background, p.background],
    chromeColor: p.primary,
    chromeForeground: const Color(0xFFF7F6F0),
    cardShadow: const [],
    barColor: p.background,
    barForeground: p.ink,
    barSelected: p.primary,
    accent: p.accent,
  );

  static GlassTheme darkFor(WirdPalette p) => GlassTheme(
    blurSigma: 0,
    fillColor: p.darkSurface,
    borderColor: p.darkLine,
    borderWidth: 1,
    cardRadius: WirdRadius.card,
    backgroundGradient: [p.darkBackground, p.darkBackground],
    chromeColor: p.darkSurfaceAlt,
    chromeForeground: WirdPalette.darkInk,
    cardShadow: const [],
    barColor: p.darkBackground,
    barForeground: WirdPalette.darkInk,
    barSelected: p.darkPrimary,
    accent: p.darkAccent,
  );

  static GlassTheme amoledFor(WirdPalette p) => GlassTheme(
    blurSigma: 0,
    fillColor: const Color(0xFF111412),
    borderColor: const Color(0xFF262B28),
    borderWidth: 1,
    cardRadius: WirdRadius.card,
    backgroundGradient: const [Colors.black, Colors.black],
    chromeColor: const Color(0xFF151A17),
    chromeForeground: WirdPalette.darkInk,
    cardShadow: const [],
    barColor: Colors.black,
    barForeground: WirdPalette.darkInk,
    barSelected: p.darkPrimary,
    accent: p.darkAccent,
  );

  /// Fallbacks for widgets built outside a themed tree (tests).
  static final light = lightFor(defaultPalette);
  static final dark = darkFor(defaultPalette);
  static final amoled = amoledFor(defaultPalette);

  @override
  GlassTheme copyWith({
    double? blurSigma,
    Color? fillColor,
    Color? borderColor,
    double? borderWidth,
    double? cardRadius,
    List<Color>? backgroundGradient,
    Color? chromeColor,
    Color? chromeForeground,
    List<BoxShadow>? cardShadow,
    Color? barColor,
    Color? barForeground,
    Color? barSelected,
    Color? accent,
  }) {
    return GlassTheme(
      blurSigma: blurSigma ?? this.blurSigma,
      fillColor: fillColor ?? this.fillColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      cardRadius: cardRadius ?? this.cardRadius,
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
      chromeColor: chromeColor ?? this.chromeColor,
      chromeForeground: chromeForeground ?? this.chromeForeground,
      cardShadow: cardShadow ?? this.cardShadow,
      barColor: barColor ?? this.barColor,
      barForeground: barForeground ?? this.barForeground,
      barSelected: barSelected ?? this.barSelected,
      accent: accent ?? this.accent,
    );
  }

  @override
  GlassTheme lerp(ThemeExtension<GlassTheme>? other, double t) {
    if (other is! GlassTheme) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t) ?? a;
    return GlassTheme(
      blurSigma: lerpDouble(blurSigma, other.blurSigma, t) ?? blurSigma,
      fillColor: c(fillColor, other.fillColor),
      borderColor: c(borderColor, other.borderColor),
      borderWidth: lerpDouble(borderWidth, other.borderWidth, t) ?? borderWidth,
      cardRadius: lerpDouble(cardRadius, other.cardRadius, t) ?? cardRadius,
      backgroundGradient: t < 0.5
          ? backgroundGradient
          : other.backgroundGradient,
      chromeColor: c(chromeColor, other.chromeColor),
      chromeForeground: c(chromeForeground, other.chromeForeground),
      cardShadow:
          BoxShadow.lerpList(cardShadow, other.cardShadow, t) ?? cardShadow,
      barColor: c(barColor, other.barColor),
      barForeground: c(barForeground, other.barForeground),
      barSelected: c(barSelected, other.barSelected),
      accent: c(accent, other.accent),
    );
  }
}

/// Text style for Quran Arabic text: the bundled Uthmani font, generous
/// line height for diacritics, right-to-left by default via directionality
/// set at the widget level (not here).
const quranTextStyle = TextStyle(
  fontFamily: 'UthmanicHafs',
  fontFamilyFallback: ['NotoNaskhArabicUI'],
  fontSize: 28,
  height: 2.2,
);

/// UI font (Wird 2.0, bundled, SIL OFL).
const wirdUiFont = 'Inter';

class AppTheme {
  AppTheme._();

  static ThemeData light([WirdPalette palette = defaultPalette]) =>
      _build(Brightness.light, palette, amoled: false);

  static ThemeData dark([WirdPalette palette = defaultPalette]) =>
      _build(Brightness.dark, palette, amoled: false);

  static ThemeData amoled([WirdPalette palette = defaultPalette]) =>
      _build(Brightness.dark, palette, amoled: true);

  static ThemeData _build(
    Brightness brightness,
    WirdPalette p, {
    required bool amoled,
  }) {
    final isLight = brightness == Brightness.light;
    final glass = isLight
        ? GlassTheme.lightFor(p)
        : amoled
        ? GlassTheme.amoledFor(p)
        : GlassTheme.darkFor(p);

    final primary = isLight ? p.primary : p.darkPrimary;
    final onPrimary = isLight ? Colors.white : const Color(0xFF0B1A14);
    final background = glass.backgroundGradient.first;
    final surface = glass.fillColor;
    final surfaceAlt = isLight
        ? p.surfaceAlt
        : (amoled ? const Color(0xFF1A201C) : p.darkSurfaceAlt);
    final ink = isLight ? p.ink : WirdPalette.darkInk;
    final muted = isLight ? p.muted : WirdPalette.darkMuted;
    final line = glass.borderColor;
    final accent = isLight ? p.accent : p.darkAccent;

    final scheme =
        ColorScheme.fromSeed(
          seedColor: p.primary,
          brightness: brightness,
        ).copyWith(
          primary: primary,
          onPrimary: onPrimary,
          primaryContainer: surfaceAlt,
          onPrimaryContainer: ink,
          secondary: accent,
          onSecondary: Colors.black,
          secondaryContainer: isLight
              ? Color.lerp(p.accent, Colors.white, 0.72)!
              : Color.lerp(p.accent, const Color(0xFF0A0F0C), 0.7)!,
          onSecondaryContainer: ink,
          tertiary: primary,
          onTertiary: onPrimary,
          surface: background,
          onSurface: ink,
          onSurfaceVariant: muted,
          surfaceContainerLowest: surface,
          surfaceContainerLow: surface,
          surfaceContainer: surface,
          surfaceContainerHigh: surfaceAlt,
          surfaceContainerHighest: surfaceAlt,
          outline: muted,
          outlineVariant: line,
          error: isLight ? const Color(0xFFA94E49) : const Color(0xFFF0A49F),
          onError: isLight ? Colors.white : const Color(0xFF3A0E0B),
        );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: wirdUiFont,
      scaffoldBackgroundColor: background,
      extensions: [glass],
    );

    final t = base.textTheme;
    TextStyle? s(
      TextStyle? x,
      double size,
      FontWeight w, {
      double? height,
      Color? color,
      double spacing = 0,
    }) => x?.copyWith(
      fontSize: size,
      fontWeight: w,
      height: height,
      letterSpacing: spacing,
      color: color ?? ink,
    );
    // Type scale 12–34 (design tokens).
    final textTheme = t.copyWith(
      displaySmall: s(t.displaySmall, 34, FontWeight.w600, spacing: -0.5),
      headlineMedium: s(t.headlineMedium, 28, FontWeight.w600, spacing: -0.3),
      headlineSmall: s(t.headlineSmall, 24, FontWeight.w600, spacing: -0.2),
      titleLarge: s(t.titleLarge, 22, FontWeight.w600, spacing: -0.2),
      titleMedium: s(t.titleMedium, 17, FontWeight.w600),
      titleSmall: s(t.titleSmall, 15, FontWeight.w600),
      bodyLarge: s(t.bodyLarge, 17, FontWeight.w400, height: 1.5),
      bodyMedium: s(t.bodyMedium, 15, FontWeight.w400, height: 1.45),
      bodySmall: s(t.bodySmall, 13, FontWeight.w400, height: 1.4, color: muted),
      labelLarge: s(t.labelLarge, 15, FontWeight.w600),
      labelMedium: s(t.labelMedium, 13, FontWeight.w500, color: muted),
      labelSmall: s(t.labelSmall, 12, FontWeight.w500, color: muted),
    );

    final controlShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(WirdRadius.control),
    );
    const minTap = Size(48, 48);

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: glass.barColor,
        foregroundColor: glass.barForeground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      dividerTheme: DividerThemeData(color: line, thickness: 1, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size(64, 52),
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: controlShape,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          elevation: 0,
          minimumSize: const Size(64, 52),
          textStyle: textTheme.labelLarge,
          shape: controlShape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size(64, 48),
          side: BorderSide(color: line, width: 1.2),
          textStyle: textTheme.labelLarge,
          shape: controlShape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          minimumSize: minTap,
          textStyle: textTheme.labelLarge,
          shape: controlShape,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: minTap),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: surfaceAlt,
        side: BorderSide(color: line),
        labelStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
        checkmarkColor: primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WirdRadius.control),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: muted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WirdRadius.control),
          borderSide: BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WirdRadius.control),
          borderSide: BorderSide(color: line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WirdRadius.control),
          borderSide: BorderSide(color: primary, width: 1.6),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WirdRadius.card),
          side: BorderSide(color: line),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: primary,
        textColor: ink,
        minVerticalPadding: 12,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WirdRadius.control),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? onPrimary : muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? primary : surfaceAlt,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? primary : line,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected) ? primary : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(onPrimary),
        side: BorderSide(color: muted, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? primary : muted,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: primary,
        inactiveTrackColor: surfaceAlt,
        thumbColor: primary,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: surfaceAlt,
        circularTrackColor: surfaceAlt,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(WirdRadius.sheet),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WirdRadius.sheet),
        ),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isLight ? p.ink : surfaceAlt,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: isLight ? Colors.white : WirdPalette.darkInk,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WirdRadius.control),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: surfaceAlt,
          selectedForegroundColor: ink,
          side: BorderSide(color: line),
          shape: controlShape,
        ),
      ),
    );
  }

  static ThemeMode flutterThemeMode(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.system:
        return ThemeMode.system;
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
      case AppThemeMode.amoled:
        return ThemeMode.dark;
    }
  }
}
