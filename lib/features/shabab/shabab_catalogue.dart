import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One video on a Shabab Us Sunnah channel.
class ShababLesson {
  const ShababLesson({
    required this.id,
    required this.lang,
    required this.title,
    required this.published,
    required this.topic,
    this.series,
    this.part,
  });

  factory ShababLesson.fromJson(Map<String, dynamic> j) => ShababLesson(
    id: j['id'] as String,
    lang: j['lang'] as String,
    title: j['title'] as String,
    published: j['published'] as String? ?? '',
    topic: j['topic'] as String? ?? 'general',
    series: j['series'] as String?,
    part: j['part'] as int?,
  );

  final String id;
  final String lang;
  final String title;
  final String published;
  final String topic;
  final String? series;
  final int? part;

  /// YouTube's public thumbnail; shown with a link back to the video.
  String get thumbnail => 'https://i.ytimg.com/vi/$id/hqdefault.jpg';
  String get watchUrl => 'https://www.youtube.com/watch?v=$id';
}

/// A playlist on the channel, kept in its part order.
class ShababSeries {
  const ShababSeries({
    required this.id,
    required this.lang,
    required this.title,
    required this.topic,
    required this.lessonIds,
  });

  final String id;
  final String lang;
  final String title;
  final String topic;
  final List<String> lessonIds;
  String get playlistUrl => 'https://www.youtube.com/playlist?list=$id';
}

class ShababCatalogue {
  const ShababCatalogue({
    required this.series,
    required this.lessons,
    required this.channels,
    required this.isDraft,
    this.embedAllowed = false,
  });

  /// Parses the catalogue and keeps only what belongs to [lang]: the
  /// English channel is for the English app, the Bangla channel for the
  /// Bengali app (Waleed, 2026-11-27).
  factory ShababCatalogue.parse(String json, String lang) {
    final j = jsonDecode(json) as Map<String, dynamic>;
    final lessons = [
      for (final i in (j['items'] as List).cast<Map<String, dynamic>>())
        if (i['lang'] == lang) ShababLesson.fromJson(i),
    ];
    final ids = {for (final l in lessons) l.id};
    final series = [
      for (final s in (j['series'] as List).cast<Map<String, dynamic>>())
        if (s['lang'] == lang)
          ShababSeries(
            id: s['id'] as String,
            lang: lang,
            title: s['title'] as String,
            topic: s['topic'] as String? ?? 'general',
            lessonIds: [
              for (final id in (s['items'] as List).cast<String>())
                if (ids.contains(id)) id,
            ],
          ),
    ].where((s) => s.lessonIds.isNotEmpty).toList();
    final channels = {
      for (final c in (j['channels'] as List).cast<Map<String, dynamic>>())
        c['lang'] as String: c['url'] as String,
    };
    return ShababCatalogue(
      series: series,
      lessons: lessons,
      channels: channels,
      isDraft: j['status'] == 'draft',
      // In-app playback only with a recorded permission (brief v4 §8.3).
      embedAllowed: (j['rights'] as Map<String, dynamic>?)?['embed'] == true,
    );
  }

  final List<ShababSeries> series;
  final List<ShababLesson> lessons;
  final Map<String, String> channels;
  final bool isDraft;

  /// The publisher allowed playback inside Wird (official embedded player).
  /// Without it, lessons show a "watch on YouTube" link instead.
  final bool embedAllowed;

  ShababLesson? lesson(String id) =>
      lessons.where((l) => l.id == id).firstOrNull;

  /// Videos that aren't part of a series, newest first.
  List<ShababLesson> get loose => [
    for (final l in lessons)
      if (l.series == null || !series.any((s) => s.id == l.series)) l,
  ]..sort((a, b) => b.published.compareTo(a.published));
}

/// The hub only exists for these app languages.
const shababLanguages = {'en', 'bn'};

final shababCatalogueProvider = FutureProvider.family<ShababCatalogue, String>((
  ref,
  lang,
) async {
  final raw = await rootBundle.loadString('assets/data/shabab_catalogue.json');
  return ShababCatalogue.parse(raw, lang);
});
