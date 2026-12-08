import '../../shared/ui/loading_skeleton.dart';
import 'dart:async';

import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wird/l10n/gen/app_localizations.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../core/db/database.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/state_view.dart';
import 'shabab_catalogue.dart';
import 'shabab_hub_screen.dart' show openOnYouTube;

/// Saved progress for one video (resume point, bookmark, note).
final shababProgressProvider =
    StreamProvider.family<ShababProgressData?, String>((ref, id) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.shababProgress)..where((t) => t.videoId.equals(id))).watchSingleOrNull();
});

/// All saved progress rows, newest first (Continue watching / Saved).
final shababAllProgressProvider = StreamProvider<List<ShababProgressData>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.shababProgress)
        ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
      .watch();
});

/// Plays one lesson inside Wird with YouTube's official embedded player
/// (no downloading, no audio extraction, no background play).
class ShababPlayerScreen extends ConsumerWidget {
  const ShababPlayerScreen({super.key, required this.videoId});
  final String videoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final cat = ref.watch(shababCatalogueProvider(lang));
    final saved = ref.watch(shababProgressProvider(videoId));
    return GlassScaffold(
      appBar: GlassAppBar(title: Text(l.shababTitle)),
      contentPadding: EdgeInsets.zero,
      body: cat.when(
        loading: () => const LoadingSkeleton(),
        error: (e, _) => StateView(kind: StateKind.error, message: l.commonFailedToLoad('$e')),
        data: (c) {
          final lesson = c.lesson(videoId);
          if (lesson == null) {
            return StateView(kind: StateKind.noResults, message: l.shababUnavailable);
          }
          if (!c.embedAllowed) {
            return StateView(
              kind: StateKind.noResults,
              message: l.shababRestricted,
              actionLabel: l.shababWatch,
              onAction: () => openOnYouTube(lesson.watchUrl),
            );
          }
          if (saved.isLoading) return const Center(child: CircularProgressIndicator());
          return _Player(
            lesson: lesson,
            catalogue: c,
            startAt: saved.value?.positionSec ?? 0,
          );
        },
      ),
    );
  }
}

class _Player extends ConsumerStatefulWidget {
  const _Player({required this.lesson, required this.catalogue, required this.startAt});
  final ShababLesson lesson;
  final ShababCatalogue catalogue;
  final int startAt;

  @override
  ConsumerState<_Player> createState() => _PlayerState();
}

class _PlayerState extends ConsumerState<_Player> {
  late final YoutubePlayerController _c;
  Timer? _saver;
  final _note = TextEditingController();
  bool _noteLoaded = false;

  @override
  void initState() {
    super.initState();
    _c = YoutubePlayerController.fromVideoId(
      videoId: widget.lesson.id,
      startSeconds: widget.startAt > 5 ? widget.startAt.toDouble() : null,
      params: YoutubePlayerParams(
        showFullscreenButton: true,
        strictRelatedVideos: true,
        playsInline: true,
        interfaceLanguage: widget.lesson.lang,
        captionLanguage: widget.lesson.lang,
        // YouTube's API terms ("API Client Identity") require a WebView
        // embed to identify the app through the HTTP Referer, set from the
        // baseUrl as https://<application id>. Without it YouTube refuses
        // the embed (errors 152/153) and only offers "Watch on YouTube".
        origin: 'https://io.github.ksulaiman579.wird',
      ),
    );
    // Save where the user is every few seconds, so leaving resumes there.
    _saver = Timer.periodic(const Duration(seconds: 5), (_) => _save());
  }

  Future<void> _save({bool? bookmarked, String? note}) async {
    try {
      final pos = (await _c.currentTime).round();
      final dur = (await _c.duration).round();
      final db = ref.read(appDatabaseProvider);
      final old = await (db.select(db.shababProgress)
            ..where((t) => t.videoId.equals(widget.lesson.id)))
          .getSingleOrNull();
      if (pos <= 0 && old == null && bookmarked == null && note == null) return;
      await db.into(db.shababProgress).insertOnConflictUpdate(ShababProgressCompanion.insert(
            videoId: widget.lesson.id,
            positionSec: Value(pos > 0 ? pos : (old?.positionSec ?? 0)),
            durationSec: Value(dur > 0 ? dur : old?.durationSec),
            bookmarked: Value(bookmarked ?? old?.bookmarked ?? false),
            note: Value(note ?? old?.note),
            updatedAt: DateTime.now(),
          ));
    } catch (_) {
      // The player may not be ready yet; the next tick tries again.
    }
  }

  @override
  void dispose() {
    _saver?.cancel();
    _save();
    _c.close();
    _note.dispose();
    super.dispose();
  }

  String _fmt(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final saved = ref.watch(shababProgressProvider(widget.lesson.id)).value;
    if (!_noteLoaded && saved != null) {
      _note.text = saved.note ?? '';
      _noteLoaded = true;
    }
    final series = widget.catalogue.series
        .where((s) => s.lessonIds.contains(widget.lesson.id))
        .firstOrNull;
    final nextId = series == null
        ? null
        : (() {
            final i = series.lessonIds.indexOf(widget.lesson.id);
            return i >= 0 && i + 1 < series.lessonIds.length ? series.lessonIds[i + 1] : null;
          })();
    return YoutubePlayerScaffold(
      controller: _c,
      builder: (context, player) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(12), child: player),
          YoutubeValueBuilder(
            controller: _c,
            builder: (context, v) => v.hasError
                ? Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Column(children: [
                      Text(l.shababUnavailable, textAlign: TextAlign.center),
                      TextButton(
                        onPressed: () => openOnYouTube(widget.lesson.watchUrl),
                        child: Text(l.shababWatch),
                      ),
                    ]),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),
          Text(widget.lesson.title, style: t.titleMedium),
          if (series != null) Text(series.title, style: t.bodySmall),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            FilterChip(
              selected: saved?.bookmarked ?? false,
              label: Text((saved?.bookmarked ?? false) ? l.shababUnsave : l.shababSave),
              onSelected: (v) => _save(bookmarked: v),
            ),
            if (nextId != null)
              ActionChip(
                avatar: const Icon(Icons.skip_next_rounded, size: 18),
                label: Text(l.shababNext),
                onPressed: () => context.pushReplacement('/shabab/watch/$nextId'),
              ),
          ]),
          const SizedBox(height: 16),
          Text(l.shababNotes, style: t.titleSmall),
          const SizedBox(height: 6),
          TextField(
            controller: _note,
            minLines: 3,
            maxLines: 8,
            decoration: InputDecoration(
              hintText: l.shababNoteHint,
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                tooltip: l.shababAddTime,
                icon: const Icon(Icons.schedule_rounded),
                onPressed: () async {
                  final pos = (await _c.currentTime).round();
                  final add = '[${_fmt(pos)}] ';
                  final sel = _note.selection;
                  final at = sel.isValid ? sel.start : _note.text.length;
                  _note.text = _note.text.replaceRange(at, at, add);
                  _note.selection = TextSelection.collapsed(offset: at + add.length);
                },
              ),
            ),
            onChanged: (v) => _save(note: v),
          ),
        ],
      ),
    );
  }
}
