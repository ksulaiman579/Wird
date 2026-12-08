// Not a unit test: scores model transcripts of reciter audio with the app's
// own alignment. Run: flutter test test/tool_eval --dart-define=HEARD=<heard.json>
@Tags(['eval'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/recitation/recitation_align.dart';

void main() {
  test('score', () {
    const path = String.fromEnvironment('HEARD');
    if (path.isEmpty) return;
    final heard =
        jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
    final rows = <Map<String, Object?>>[];
    heard.forEach((key, v) {
      final sa = key.substring(key.length - 6);
      final s = int.parse(sa.substring(0, 3)), a = int.parse(sa.substring(3));
      final surah = jsonDecode(
        File(
          'assets/data/quran/surah_${s.toString().padLeft(3, '0')}.json',
        ).readAsStringSync(),
      );
      final text =
          (surah['ayahs'] as List).firstWhere((x) => x['ayah'] == a)['arabic']
              as String;
      final words = alignRecitation(text, (v as Map)['heard'] as String);
      rows.add({
        'key': key,
        'ok': words.where((w) => w.kind == EventKind.ok).length,
        'total': text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length,
        'flags': [
          for (final w in words)
            if (w.kind != EventKind.ok)
              '${w.kind.name}:${w.verified ?? ''}>${w.heard ?? ''}',
        ],
      });
    });
    File(
      path.replaceAll('.json', '_scored.json'),
    ).writeAsStringSync(const JsonEncoder.withIndent(' ').convert(rows));
  });
}
