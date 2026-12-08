import 'package:flutter/material.dart';

import '../../core/content/tajweed_data.dart';

/// Formats Uthmanic Hafs Arabic text with Tajweed highlights and color-coded
/// waqf (stop) signs (Item 5.4).
class TajweedTextFormatter {
  static const _waqfMandatory = '\u06D8'; // ۘ
  static const _waqfPermissible = '\u06DA'; // ۚ
  static const _waqfContinuePref = '\u06D6'; // ۖ
  static const _waqfStopPref = '\u06D7'; // ۗ
  static const _waqfNoStop = '\u06D9'; // ۙ
  static const _waqfThreeDots = '\u06DB'; // ۛ
  static const _sajdahMark = '\u06E9'; // ۩

  static bool isWaqfMark(String char) {
    return char == _waqfMandatory ||
        char == _waqfPermissible ||
        char == _waqfContinuePref ||
        char == _waqfStopPref ||
        char == _waqfNoStop ||
        char == _waqfThreeDots ||
        char == _sajdahMark;
  }

  static Color? getWaqfColor(String char) {
    switch (char) {
      case _waqfMandatory:
        return Colors.redAccent;
      case _waqfPermissible:
        return Colors.orangeAccent;
      case _waqfStopPref:
        return Colors.amber;
      case _waqfContinuePref:
        return Colors.green;
      case _waqfNoStop:
        return Colors.blueAccent;
      case _waqfThreeDots:
        return Colors.purpleAccent;
      case _sajdahMark:
        return Colors.teal;
      default:
        return null;
    }
  }

  /// Formats Arabic string into styled [TextSpan]s. With [rules] and
  /// [data], letters covered by a Tajweed rule span take that rule's colour
  /// (the text itself is never changed); waqf signs keep their colours.
  static TextSpan format(
    String arabic, {
    required double fontSize,
    Color? baseColor,
    required bool enabled,
    double height = 2.0,
    List<TajweedSpan>? rules,
    TajweedData? data,
    bool dark = false,
  }) {
    final baseStyle = TextStyle(
      fontFamily: 'UthmanicHafs',
      fontFamilyFallback: const ['NotoNaskhArabicUI'],
      fontSize: fontSize,
      height: height,
      color: baseColor,
    );

    if (!enabled) {
      return TextSpan(text: arabic, style: baseStyle);
    }
    if (rules != null && data != null && rules.isNotEmpty) {
      final spans = <TextSpan>[];
      var at = 0;
      void plain(int end) {
        if (end > at) {
          spans.add(
            format(
              arabic.substring(at, end),
              fontSize: fontSize,
              baseColor: baseColor,
              enabled: true,
              height: height,
            ),
          );
        }
      }

      for (final r in validSpans(rules, arabic.length)) {
        plain(r.start);
        final rule = data.rules[r.rule]!;
        spans.add(
          TextSpan(
            text: arabic.substring(r.start, r.end),
            style: baseStyle.copyWith(
              color: dark ? rule.darkColor : rule.color,
            ),
          ),
        );
        at = r.end;
      }
      plain(arabic.length);
      return TextSpan(children: spans, style: baseStyle);
    }

    final spans = <TextSpan>[];
    final buffer = StringBuffer();

    for (var i = 0; i < arabic.length; i++) {
      final char = arabic[i];

      if (isWaqfMark(char)) {
        if (buffer.isNotEmpty) {
          spans.add(TextSpan(text: buffer.toString(), style: baseStyle));
          buffer.clear();
        }
        final waqfColor = getWaqfColor(char);
        spans.add(
          TextSpan(
            text: char,
            style: baseStyle.copyWith(
              color: waqfColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      } else if (char == '\u06E4' || char == '\u0653') {
        // Madd elongation mark
        if (buffer.isNotEmpty) {
          spans.add(TextSpan(text: buffer.toString(), style: baseStyle));
          buffer.clear();
        }
        spans.add(
          TextSpan(
            text: char,
            style: baseStyle.copyWith(color: Colors.cyan),
          ),
        );
      } else {
        buffer.write(char);
      }
    }

    if (buffer.isNotEmpty) {
      spans.add(TextSpan(text: buffer.toString(), style: baseStyle));
    }

    return TextSpan(children: spans, style: baseStyle);
  }
}
