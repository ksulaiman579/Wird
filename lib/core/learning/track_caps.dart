import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/database.dart';

/// The user's daily new-item amount per track (quran | hadith | dua), kept
/// in the active programme's `programme_tracks`. A missing track means "no
/// separate limit" (only the daily time budget applies); 0 pauses new
/// learning in that track while its revision continues.
Future<Map<String, int>> loadTrackCaps(AppDatabase db) async {
  final p = await _activeProgramme(db);
  if (p == null) return const {};
  final rows = await (db.select(db.programmeTracks)
        ..where((t) => t.programmeId.equals(p.id)))
      .get();
  return {for (final r in rows) r.track: r.paused ? 0 : r.dailyNewTarget};
}

/// Saves [caps]; a null value removes that track's limit. Creates the
/// user's programme the first time. Never touches learning history.
Future<void> saveTrackCaps(AppDatabase db, Map<String, int?> caps) async {
  await db.transaction(() async {
    var p = await _activeProgramme(db);
    if (p == null) {
      final id = await db.into(db.programmes).insert(ProgrammesCompanion.insert(
            name: 'My programme',
            kind: 'custom',
            createdAt: DateTime.now(),
          ));
      p = await (db.select(db.programmes)..where((t) => t.id.equals(id))).getSingle();
    }
    for (final e in caps.entries) {
      final q = db.delete(db.programmeTracks)
        ..where((t) => t.programmeId.equals(p!.id) & t.track.equals(e.key));
      await q.go();
      if (e.value != null) {
        await db.into(db.programmeTracks).insert(ProgrammeTracksCompanion.insert(
              programmeId: p.id,
              track: e.key,
              dailyNewTarget: e.value!,
            ));
      }
    }
  });
}

Future<Programme?> _activeProgramme(AppDatabase db) => (db.select(db.programmes)
      ..where((t) => t.status.equals('active'))
      ..orderBy([(t) => OrderingTerm.asc(t.id)])
      ..limit(1))
    .getSingleOrNull();

/// Re-read after [saveTrackCaps] with `ref.invalidate(trackCapsProvider)`.
final trackCapsProvider = FutureProvider<Map<String, int>>(
  (ref) => loadTrackCaps(ref.watch(appDatabaseProvider)),
);
