// Not a unit test: replays live reveal + final judgement on recorded chunk
// transcripts (tool/recitation_eval/reveal_new.py).
// Run: flutter test test/tool_eval/eval_reveal_test.dart --dart-define=REVEAL=<reveal_new.json>
@Tags(['eval'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/recitation/live_reveal.dart';
import 'package:wird/core/recitation/recitation_align.dart';

void main() {
  test('reveal', () {
    const path = String.fromEnvironment('REVEAL');
    if (path.isEmpty) return;
    final runs =
        jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
    final surah = jsonDecode(
      File('assets/data/quran/surah_001.json').readAsStringSync(),
    );
    final fatihah = [
      for (final a in surah['ayahs'] as List) a['arabic'] as String,
    ].join(' ');
    final buf = StringBuffer();
    runs.forEach((name, r) {
      final verified = name.startsWith('both') ? '$fatihah $fatihah' : fatihah;
      final total = verified.split(' ').length;
      buf.writeln('== $name (${r['total_s']} s, $total words)');
      var revealed = 0;
      for (final c in r['chunks'] as List) {
        revealed = advanceReveal(verified, revealed, c['heard'] as String);
        buf.writeln(
          '  t=${c['t']}s read ${c['read_s']}s took ${c['secs']}s -> revealed $revealed/$total',
        );
      }
      int ok(String heard) => alignRecitation(
        verified,
        heard,
      ).where((w) => w.kind == EventKind.ok).length;
      buf.writeln(
        '  final, old (whole audio): ${ok(r['final_whole_old'] as String)}/$total ok, ${r['whole_secs']}s',
      );
      buf.writeln(
        '  final, new (${r['pieces']} pieces): ${ok(r['final_chunked'] as String)}/$total ok, ${r['final_secs']}s',
      );
    });
    File(
      path.replaceAll('.json', '_result.txt'),
    ).writeAsStringSync(buf.toString());
  });
}
