import 'dart:convert';
import 'dart:ui' show Color;

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One Tajweed rule: code from the source annotations, names, colours and a
/// short explanation per app language. Explanations are pending review by a
/// qualified teacher (see assets/data/tajweed_rules.json `review_status`).
class TajweedRule {
  const TajweedRule({
    required this.code,
    required this.arabic,
    required this.name,
    required this.color,
    required this.darkColor,
    required this.explanations,
  });

  final String code;
  final String arabic;
  final String name;
  final Color color;
  final Color darkColor;
  final Map<String, String> explanations;

  String explain(String lang) => explanations[lang] ?? explanations['en'] ?? '';

  static Color _hex(String h) => Color(int.parse('FF${h.substring(1)}', radix: 16));

  factory TajweedRule.fromJson(Map<String, dynamic> j) => TajweedRule(
        code: j['code'] as String,
        arabic: j['arabic'] as String,
        name: j['name'] as String,
        color: _hex(j['color'] as String),
        darkColor: _hex(j['darkColor'] as String),
        explanations: {
          for (final l in const ['en', 'ar', 'ur', 'hi', 'bn', 'ml', 'fil'])
            if (j[l] is String) l: j[l] as String,
        },
      );
}

/// A rule span inside one ayah's Arabic text (UTF-16 offsets).
class TajweedSpan {
  const TajweedSpan(this.start, this.end, this.rule);
  final int start;
  final int end;
  final String rule;
}

class TajweedData {
  TajweedData(this.rules, this._spans, {required this.reviewed});

  final Map<String, TajweedRule> rules;
  final Map<String, List<TajweedSpan>> _spans;

  /// False until a qualified reviewer has signed off the rule texts.
  final bool reviewed;

  List<TajweedSpan> spansFor(int surah, int ayah) => _spans['$surah:$ayah'] ?? const [];

  /// Parses the two bundled files. Spans that don't fit [arabicLength]
  /// can't be trusted and are dropped by the caller via [validSpans].
  static TajweedData parse(String rulesJson, String spansJson) {
    final r = jsonDecode(rulesJson) as Map<String, dynamic>;
    final rules = {
      for (final j in (r['rules'] as List).cast<Map<String, dynamic>>())
        j['code'] as String: TajweedRule.fromJson(j),
    };
    final s = jsonDecode(spansJson) as Map<String, dynamic>;
    final spans = <String, List<TajweedSpan>>{
      for (final e in s.entries)
        e.key: [
          for (final x in (e.value as List).cast<List>())
            if (rules.containsKey(x[2])) TajweedSpan(x[0] as int, x[1] as int, x[2] as String),
        ],
    };
    return TajweedData(rules, spans, reviewed: r['review_status'] == 'approved');
  }
}

/// Only spans that lie inside the text, in order, without overlap.
List<TajweedSpan> validSpans(List<TajweedSpan> spans, int textLength) {
  final out = <TajweedSpan>[];
  var last = 0;
  for (final s in [...spans]..sort((a, b) => a.start.compareTo(b.start))) {
    if (s.start < last || s.end > textLength || s.end <= s.start) continue;
    out.add(s);
    last = s.end;
  }
  return out;
}

final tajweedDataProvider = FutureProvider<TajweedData>((ref) async {
  final rules = await rootBundle.loadString('assets/data/tajweed_rules.json');
  final spans = await rootBundle.loadString('assets/data/quran/tajweed.json');
  return TajweedData.parse(rules, spans);
});
