// Not a unit test: prints pauseCuts piece lengths for reciter WAVs.
// Run: flutter test test/tool_eval/eval_cuts_test.dart --dart-define=AUDIO=<dir>
@Tags(['eval'])
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/recitation/live_reveal.dart';

void main() {
  test('cuts', () {
    const dir = String.fromEnvironment('AUDIO');
    if (dir.isEmpty) return;
    final all = <String, List<int>>{};
    for (final r in [
      'Husary_128kbps',
      'Alafasy_128kbps',
      'Minshawy_Murattal_128kbps',
      'Maher_AlMuaiqly_64kbps',
    ]) {
      final b = BytesBuilder();
      for (var a = 1; a <= 7; a++) {
        b.add(File('$dir/${r}_00100$a.wav').readAsBytesSync().sublist(44));
      }
      final pcm = b.toBytes();
      final s = Int16List.sublistView(pcm, 0, pcm.length ~/ 2 * 2);
      final cuts = pauseCuts(s);
      all[r] = cuts;
      var start = 0;
      final lens = [
        for (final c in cuts)
          ((c - (start, start = c).$1) / 16000).toStringAsFixed(1),
      ];
      // ignore: avoid_print
      print('$r ${cuts.length} pieces $lens');
    }
    File('$dir/../dart_cuts.json').writeAsStringSync(jsonEncode(all));
  });
}
