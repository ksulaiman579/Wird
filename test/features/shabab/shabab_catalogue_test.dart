import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/features/shabab/shabab_catalogue.dart';

void main() {
  final raw = File('assets/data/shabab_catalogue.json').readAsStringSync();

  test('English app gets only the English channel', () {
    final c = ShababCatalogue.parse(raw, 'en');
    expect(c.lessons, isNotEmpty);
    expect(c.lessons.every((l) => l.lang == 'en'), isTrue);
    expect(c.series.every((s) => s.lang == 'en'), isTrue);
  });

  test('Bengali app gets only the Bangla channel', () {
    final c = ShababCatalogue.parse(raw, 'bn');
    expect(c.lessons, isNotEmpty);
    expect(c.lessons.every((l) => l.lang == 'bn'), isTrue);
  });

  test('no lesson is listed twice under the same title', () {
    for (final lang in ['en', 'bn']) {
      final titles = [for (final l in ShababCatalogue.parse(raw, lang).lessons) l.title.trim()];
      expect(titles.toSet().length, titles.length, reason: lang);
    }
  });

  test('other languages get nothing', () {
    for (final lang in ['ar', 'ur', 'hi', 'ml', 'fil']) {
      expect(ShababCatalogue.parse(raw, lang).lessons, isEmpty);
      expect(shababLanguages.contains(lang), isFalse);
    }
  });

  test('every video ID is a well-formed YouTube ID, series keep their order', () {
    final c = ShababCatalogue.parse(raw, 'en');
    final id = RegExp(r'^[A-Za-z0-9_-]{11}$');
    for (final l in c.lessons) {
      expect(id.hasMatch(l.id), isTrue, reason: l.id);
    }
    for (final s in c.series) {
      final parts = [for (final i in s.lessonIds) c.lesson(i)!.part]
          .whereType<int>()
          .toList();
      expect(parts, orderedEquals([...parts]..sort()));
    }
  });

  test('in-app playback only when the catalogue records permission', () {
    expect(ShababCatalogue.parse(raw, 'en').embedAllowed, isTrue);
    final noRights = raw.replaceFirst('"embed": true', '"embed": false');
    expect(ShababCatalogue.parse(noRights, 'en').embedAllowed, isFalse);
    final rights = (jsonDecode(raw) as Map<String, dynamic>)['rights'] as Map<String, dynamic>;
    for (final k in ['download', 'offline', 'background', 'audioOnly']) {
      expect(rights[k], isFalse, reason: k);
    }
  });
}
