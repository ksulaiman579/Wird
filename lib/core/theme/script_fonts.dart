import 'package:flutter/material.dart';

/// Bundled fonts for scripts the phone (and, offline, the web app) may not
/// have: Bengali, Devanagari (Hindi), Malayalam, and Nastaliq for Urdu.
/// Used as per-character fallbacks, so Latin text keeps the normal font.
/// Nastaliq is only added for the Urdu UI — Arabic text stays in Naskh.
List<String> scriptFontFallbacks(String languageCode) => [
  if (languageCode == 'ur') 'NotoNastaliqUrdu',
  'NotoSansBengali',
  'NotoSansDevanagari',
  'NotoSansMalayalam',
  // Arabic UI text and ﷺ inside Latin text (web has no system fallback).
  'NotoNaskhArabicUI',
];

/// [theme] with the script fallbacks applied to every text style.
ThemeData withScriptFonts(ThemeData theme, String languageCode) {
  final fallbacks = scriptFontFallbacks(languageCode);
  // Nastaliq glyphs are much taller than the Latin UI font's line box, so
  // without extra line height stacked Urdu lines overlap each other.
  final tall = languageCode == 'ur';
  TextStyle? h(TextStyle? x) =>
      (x == null || !tall) ? x : x.copyWith(height: 1.9);
  TextTheme apply(TextTheme t) => t
      .copyWith(
        displayLarge: h(t.displayLarge),
        displayMedium: h(t.displayMedium),
        displaySmall: h(t.displaySmall),
        headlineLarge: h(t.headlineLarge),
        headlineMedium: h(t.headlineMedium),
        headlineSmall: h(t.headlineSmall),
        titleLarge: h(t.titleLarge),
        titleMedium: h(t.titleMedium),
        titleSmall: h(t.titleSmall),
        bodyLarge: h(t.bodyLarge),
        bodyMedium: h(t.bodyMedium),
        bodySmall: h(t.bodySmall),
        labelLarge: h(t.labelLarge),
        labelMedium: h(t.labelMedium),
        labelSmall: h(t.labelSmall),
      )
      .apply(fontFamilyFallback: fallbacks);
  // Button, chip and app-bar styles were copied from the text theme before
  // the fallbacks existed, so give them the same fallbacks here.
  TextStyle? f(TextStyle? x) => x?.copyWith(fontFamilyFallback: fallbacks);
  ButtonStyle? b(ButtonStyle? st) => st?.copyWith(
    textStyle: st.textStyle == null
        ? null
        : WidgetStateProperty.resolveWith(
            (states) => f(st.textStyle!.resolve(states)),
          ),
  );
  return theme.copyWith(
    textTheme: apply(theme.textTheme),
    primaryTextTheme: apply(theme.primaryTextTheme),
    filledButtonTheme: FilledButtonThemeData(
      style: b(theme.filledButtonTheme.style),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: b(theme.elevatedButtonTheme.style),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: b(theme.outlinedButtonTheme.style),
    ),
    textButtonTheme: TextButtonThemeData(
      style: b(theme.textButtonTheme.style),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: b(theme.segmentedButtonTheme.style),
      selectedIcon: theme.segmentedButtonTheme.selectedIcon,
    ),
    chipTheme: theme.chipTheme.copyWith(
      labelStyle: f(theme.chipTheme.labelStyle),
      secondaryLabelStyle: f(theme.chipTheme.secondaryLabelStyle),
    ),
    appBarTheme: theme.appBarTheme.copyWith(
      titleTextStyle: f(theme.appBarTheme.titleTextStyle),
      toolbarTextStyle: f(theme.appBarTheme.toolbarTextStyle),
    ),
  );
}
