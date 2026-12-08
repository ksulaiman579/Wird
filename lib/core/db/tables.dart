import 'package:drift/drift.dart';

/// Local profile — purely on-device, no accounts.
class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get avatarEmoji => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Singleton row (id always 1) describing the user's memorization plan.
class UserPlans extends Table {
  IntColumn get id => integer()();
  TextColumn get scope => text()(); // quran | hadith | both
  TextColumn get quranSelectionType => text().nullable()(); // surahs | juz | whole
  TextColumn get quranSelectionJson => text().nullable()();
  TextColumn get direction =>
      text().withDefault(const Constant('normal'))(); // normal | reversed
  IntColumn get dailyMinutes => integer()();
  TextColumn get reciter =>
      text().withDefault(const Constant('Husary_128kbps'))();
  IntColumn get weeklyGoal => integer().withDefault(const Constant(7))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One row per memorizable unit (ayah-group, hadith, or dua). Generated
/// eagerly at onboarding, ordered by [orderIndex] per the chosen direction.
// Today/session pick due items by status + due date (M27.7).
@TableIndex(name: 'srs_items_status_due', columns: {#status, #dueDate})
class SrsItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get contentType => text()(); // quran | hadith | dua
  TextColumn get contentKey =>
      text().unique()(); // q:2:1-5 / h:nawawi:1 / d:hm-1
  IntColumn get orderIndex => integer()();
  IntColumn get wordCount => integer()();
  TextColumn get status =>
      text().withDefault(const Constant('new'))(); // new|learning|review|lapsed
  RealColumn get easeFactor => real().withDefault(const Constant(2.5))();
  IntColumn get intervalDays => integer().withDefault(const Constant(0))();
  IntColumn get repetitions => integer().withDefault(const Constant(0))();
  // Index into sm2_scheduler's learning-step ladder while status is
  // learning/lapsed; meaningless (ignored) once status reaches review.
  IntColumn get learningStep => integer().withDefault(const Constant(0))();
  DateTimeColumn get dueDate => dateTime().nullable()();
  DateTimeColumn get introducedAt => dateTime().nullable()();
}

/// Per-review audit trail — stats, accuracy, and algorithm tuning.
// Stats and deletes look logs up by item (M27.7).
@TableIndex(name: 'review_logs_item', columns: {#itemId})
class ReviewLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer().references(SrsItems, #id)();
  DateTimeColumn get reviewedAt => dateTime()();
  IntColumn get grade => integer()(); // 0-5, mapped from Again/Hard/Good/Easy
  IntColumn get intervalBefore => integer()();
  IntColumn get intervalAfter => integer()();
}

/// One row per calendar day — powers the Today screen, streaks, and heatmap.
class DailySessions extends Table {
  TextColumn get day => text()(); // YYYY-MM-DD
  IntColumn get newItemsPlanned => integer()();
  IntColumn get newItemsDone => integer().withDefault(const Constant(0))();
  IntColumn get reviewsPlanned => integer()();
  IntColumn get reviewsDone => integer().withDefault(const Constant(0))();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {day};
}

class Achievements extends Table {
  TextColumn get achievementId => text()();
  DateTimeColumn get unlockedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {achievementId};
}

/// Singleton row (id always 1).
class StreakState extends Table {
  IntColumn get id => integer()();
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  IntColumn get longestStreak => integer().withDefault(const Constant(0))();
  IntColumn get freezeTokens => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastCompletedDay => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class DuaSelections extends Table {
  TextColumn get duaId => text()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {duaId};
}

/// Per-surah audio download status.
class DownloadState extends Table {
  IntColumn get surahNumber => integer()();
  TextColumn get status =>
      text().withDefault(const Constant('notDownloaded'))(); // notDownloaded|downloading|paused|downloaded|failed
  TextColumn get quality => text().nullable()(); // 64kbps | 128kbps
  TextColumn get reciter => text().nullable()();
  RealColumn get progress => real().withDefault(const Constant(0.0))();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {surahNumber};
}

/// Downloadable content packs — additional Quran translations (v2 M12) and
/// Hadith collections (v2 M13). One row per pack; [editionOrCollection] is
/// the allowlisted edition id (translations) or collection slug (hadith).
class ContentPacks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()(); // translation | hadithCollection
  TextColumn get languageOrCollection => text()(); // e.g. "fr" or "bukhari"
  TextColumn get editionOrCollection => text()(); // e.g. "fra_muhammadhamidul" or "bukhari"
  TextColumn get status =>
      text().withDefault(const Constant('notDownloaded'))(); // notDownloaded|downloading|downloaded|failed
  RealColumn get progress => real().withDefault(const Constant(0.0))();
  TextColumn get sha256 => text().nullable()();
  DateTimeColumn get installedAt => dateTime().nullable()();
  // The downloaded pack's raw JSON, stored directly in the database rather
  // than a platform-specific file/OPFS path — Drift already persists to
  // SQLite (native) / IndexedDB (web) transparently on both platforms, so
  // this sidesteps needing separate native-file and web-CacheStorage
  // storage code for what's a single ~1MB text blob per pack.
  TextColumn get data => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {type, editionOrCollection},
      ];
}

/// A user-saved bookmark into either the Quran or Hadith reader (v2 M12).
class Bookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get contentType => text()(); // quran | hadith
  TextColumn get contentKey => text().unique()(); // e.g. q:2:255 or h:bukhari:1
  DateTimeColumn get createdAt => dateTime()();
}

/// One row per downloaded Knowledge Library book (M24.4). Tracks what's
/// on disk; the catalogue metadata itself lives in the bundled
/// `assets/data/knowledge_library.json`, so only the download bookkeeping
/// is persisted here. Unlike ContentPacks (which stores the pack JSON in
/// the DB), the PDF bytes live as a file on disk — `path` points to it.
class LibraryDownloads extends Table {
  TextColumn get bookId => text()(); // catalogue book id (stringified)
  TextColumn get path => text()(); // on-disk PDF path (native)
  IntColumn get sizeBytes => integer()();
  DateTimeColumn get downloadedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {bookId};
}

/// One row per completed Tasbih session (M15.3) — kept deliberately
/// separate from `SrsItems`/`ReviewLogs`/`StreakState`: this is a simple
/// counter history, not part of the SM-2 memorization/streak system.
class TasbihSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get presetLabel => text()(); // e.g. "33-33-34", "100", "Custom"
  IntColumn get targetCount => integer()();
  IntColumn get completedCount => integer()();
  DateTimeColumn get completedAt => dateTime()();
}

// ---------------------------------------------------------------------------
// Learning programmes (brief v4, schema 9). A programme is the user's own
// mix of Quran, Hadith and Dua items with a separate daily amount per track.
// Completed programmes are kept (status = completed), never deleted, so
// history and achievements survive starting a new one.
// ---------------------------------------------------------------------------

class Programmes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get kind => text()(); // guided | custom
  TextColumn get curriculumId => text().nullable()(); // for guided programmes
  TextColumn get status =>
      text().withDefault(const Constant('active'))(); // active | paused | completed
  IntColumn get studyDaysMask =>
      integer().withDefault(const Constant(127))(); // bit 0 = Monday … bit 6 = Sunday
  IntColumn get minutesPerDay => integer().nullable()();
  TextColumn get preferredTime => text().nullable()(); // HH:mm
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get summaryJson => text().nullable()(); // completion summary
}

/// Per-track settings inside a programme (one row per enabled track).
class ProgrammeTracks extends Table {
  IntColumn get programmeId => integer().references(Programmes, #id)();
  TextColumn get track => text()(); // quran | hadith | dua
  IntColumn get dailyNewTarget => integer()(); // new units per study day
  BoolColumn get paused => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {programmeId, track};
}

/// The exact items the user chose, in their order. Removing an item marks it
/// `removed` instead of deleting it, so its history stays.
@TableIndex(name: 'programme_items_prog', columns: {#programmeId, #position})
class ProgrammeItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programmeId => integer().references(Programmes, #id)();
  TextColumn get track => text()(); // quran | hadith | dua
  TextColumn get contentKey => text()(); // same keys as SrsItems (q:2:255, h:nawawi:1, hm-12)
  IntColumn get position => integer()();
  IntColumn get workloadUnits => integer()(); // length-based effort estimate (words)
  TextColumn get status => text().withDefault(
      const Constant('pending'))(); // pending | learning | learned | removed
  DateTimeColumn get addedAt => dateTime()();
}

/// Item-level performance: one row per practice attempt (recall, recitation,
/// meaning question). Feeds adaptive pacing and the per-track trackers.
@TableIndex(name: 'item_attempts_key', columns: {#contentKey, #at})
class ItemAttempts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get track => text()(); // quran | hadith | dua
  TextColumn get contentKey => text()();
  DateTimeColumn get at => dateTime()();
  TextColumn get kind => text()(); // recall | recite | meaning | delayed_recall
  RealColumn get accuracy => real()(); // 0..1
  IntColumn get hintsUsed => integer().withDefault(const Constant(0))();
  IntColumn get tries => integer().withDefault(const Constant(1))();
  IntColumn get durationMs => integer().nullable()();
  TextColumn get confidence => text().nullable()(); // high | medium | low (recitation)
  IntColumn get userDifficulty => integer().nullable()(); // 1 easy … 3 hard
}

/// Shabab Us Sunnah: where the user stopped, bookmarks and a short note.
class ShababProgress extends Table {
  TextColumn get videoId => text()();
  IntColumn get positionSec => integer().withDefault(const Constant(0))();
  IntColumn get durationSec => integer().nullable()();
  BoolColumn get bookmarked => boolean().withDefault(const Constant(false))();
  TextColumn get note => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {videoId};
}
