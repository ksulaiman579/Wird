import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show InsertMode;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../db/database.dart';

/// Bumped whenever the exported shape changes in a way that needs explicit
/// migration on import; [restoreFromJson] refuses anything newer than this.
/// 2 (brief v4): adds programmes, item attempts and Shabab progress. Version 1
/// backups still restore (those tables are then left as they are); an older
/// app refuses a version 2 file instead of silently dropping the new data.
const backupSchemaVersion = 2;

class BackupSchemaException implements Exception {
  BackupSchemaException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Export/import/reset of everything that makes up a user's progress:
/// every `AppDatabase` table plus the handful of `shared_preferences` keys
/// this app writes (theme, notification prefs, cached location, etc).
///
/// Split into a testable core ([buildBackupJson]/[restoreFromJson], DB +
/// prefs only) and thin plugin wrappers ([exportViaShare]/
/// [importViaFilePicker]) that this container can't exercise directly —
/// same pattern as the audio/download/notification services.
class BackupService {
  BackupService(this.db);

  final AppDatabase db;

  Future<Map<String, dynamic>> buildBackupJson() async {
    final prefs = await SharedPreferences.getInstance();
    final settings = {for (final key in prefs.getKeys()) key: prefs.get(key)};

    return {
      'schemaVersion': backupSchemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'userProfiles': (await db.select(db.userProfiles).get())
          .map((r) => r.toJson())
          .toList(),
      'userPlans': (await db.select(db.userPlans).get())
          .map((r) => r.toJson())
          .toList(),
      'srsItems': (await db.select(db.srsItems).get())
          .map((r) => r.toJson())
          .toList(),
      'reviewLogs': (await db.select(db.reviewLogs).get())
          .map((r) => r.toJson())
          .toList(),
      'dailySessions': (await db.select(db.dailySessions).get())
          .map((r) => r.toJson())
          .toList(),
      'achievements': (await db.select(db.achievements).get())
          .map((r) => r.toJson())
          .toList(),
      'streakState': (await db.select(db.streakState).get())
          .map((r) => r.toJson())
          .toList(),
      'duaSelections': (await db.select(db.duaSelections).get())
          .map((r) => r.toJson())
          .toList(),
      'bookmarks': (await db.select(db.bookmarks).get())
          .map((r) => r.toJson())
          .toList(),
      'tasbihSessions': (await db.select(db.tasbihSessions).get())
          .map((r) => r.toJson())
          .toList(),
      'programmes': (await db.select(db.programmes).get())
          .map((r) => r.toJson())
          .toList(),
      'programmeTracks': (await db.select(db.programmeTracks).get())
          .map((r) => r.toJson())
          .toList(),
      'programmeItems': (await db.select(db.programmeItems).get())
          .map((r) => r.toJson())
          .toList(),
      'itemAttempts': (await db.select(db.itemAttempts).get())
          .map((r) => r.toJson())
          .toList(),
      'shababProgress': (await db.select(db.shababProgress).get())
          .map((r) => r.toJson())
          .toList(),
      // Not exported: download_state / content_packs / library_downloads.
      // They describe files on *this* device; restoring them on another
      // phone claimed downloads that weren't there. Packs are also MBs each.
      'settings': settings,
    };
  }

  Future<String> buildBackupFileName() async {
    final now = DateTime.now();
    final date =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
    return 'daily_backup_$date.daily.json';
  }

  /// Wipes every table this app writes to and every mirrored preference,
  /// then repopulates from [json] — in FK-safe order (review_logs
  /// references srs_items, so it's deleted first and inserted last).
  Future<void> restoreFromJson(Map<String, dynamic> json) async {
    final version = json['schemaVersion'];
    if (version is! int || version > backupSchemaVersion) {
      throw BackupSchemaException(
        'This backup was made by a newer version of Wird. '
        'Update the app, then try again.',
      );
    }

    // Check the settings shape before touching anything, so a bad value
    // can't leave preferences half wiped.
    final settings = _settingsFrom(json['settings']);

    await db.transaction(() async {
      await db.delete(db.reviewLogs).go();
      await db.delete(db.srsItems).go();
      await db.delete(db.dailySessions).go();
      await db.delete(db.achievements).go();
      await db.delete(db.streakState).go();
      await db.delete(db.duaSelections).go();
      await db.delete(db.userPlans).go();
      await db.delete(db.userProfiles).go();
      // Added after the first backups were written: only replace them when
      // the file actually has them, so an older backup doesn't erase them.
      if (json.containsKey('bookmarks')) await db.delete(db.bookmarks).go();
      if (json.containsKey('tasbihSessions')) {
        await db.delete(db.tasbihSessions).go();
      }
      if (json.containsKey('programmes')) {
        await db.delete(db.programmeItems).go();
        await db.delete(db.programmeTracks).go();
        await db.delete(db.programmes).go();
      }
      if (json.containsKey('itemAttempts')) {
        await db.delete(db.itemAttempts).go();
      }
      if (json.containsKey('shababProgress')) {
        await db.delete(db.shababProgress).go();
      }

      for (final row in _list(json, 'userProfiles')) {
        await db
            .into(db.userProfiles)
            .insert(
              UserProfile.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'userPlans')) {
        await db
            .into(db.userPlans)
            .insert(UserPlan.fromJson(row), mode: InsertMode.insertOrReplace);
      }
      for (final row in _list(json, 'srsItems')) {
        await db
            .into(db.srsItems)
            .insert(SrsItem.fromJson(row), mode: InsertMode.insertOrReplace);
      }
      // Older backups can hold logs for items that no longer exist; with
      // foreign keys on those would fail the whole restore — skip them.
      final restoredItemIds = {
        for (final row in _list(json, 'srsItems')) row['id'],
      };
      for (final row in _list(json, 'reviewLogs')) {
        if (!restoredItemIds.contains(row['itemId'])) continue;
        await db
            .into(db.reviewLogs)
            .insert(ReviewLog.fromJson(row), mode: InsertMode.insertOrReplace);
      }
      for (final row in _list(json, 'dailySessions')) {
        await db
            .into(db.dailySessions)
            .insert(
              DailySession.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'achievements')) {
        await db
            .into(db.achievements)
            .insert(
              Achievement.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'streakState')) {
        await db
            .into(db.streakState)
            .insert(
              StreakStateData.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'duaSelections')) {
        await db
            .into(db.duaSelections)
            .insert(
              DuaSelection.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'bookmarks')) {
        await db
            .into(db.bookmarks)
            .insert(Bookmark.fromJson(row), mode: InsertMode.insertOrReplace);
      }
      for (final row in _list(json, 'tasbihSessions')) {
        await db
            .into(db.tasbihSessions)
            .insert(
              TasbihSession.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'programmes')) {
        await db
            .into(db.programmes)
            .insert(Programme.fromJson(row), mode: InsertMode.insertOrReplace);
      }
      final programmeIds = {for (final r in _list(json, 'programmes')) r['id']};
      for (final row in _list(json, 'programmeTracks')) {
        if (!programmeIds.contains(row['programmeId'])) continue;
        await db
            .into(db.programmeTracks)
            .insert(
              ProgrammeTrack.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'programmeItems')) {
        if (!programmeIds.contains(row['programmeId'])) continue;
        await db
            .into(db.programmeItems)
            .insert(
              ProgrammeItem.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'itemAttempts')) {
        await db
            .into(db.itemAttempts)
            .insert(
              ItemAttempt.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final row in _list(json, 'shababProgress')) {
        await db
            .into(db.shababProgress)
            .insert(
              ShababProgressData.fromJson(row),
              mode: InsertMode.insertOrReplace,
            );
      }
      // Old backups carry 'downloadState' — deliberately ignored (see
      // buildBackupJson).
    });

    if (settings == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    for (final MapEntry(:key, :value) in settings.entries) {
      switch (value) {
        case bool v:
          await prefs.setBool(key, v);
        case int v:
          await prefs.setInt(key, v);
        case double v:
          await prefs.setDouble(key, v);
        case String v:
          await prefs.setString(key, v);
        case List<String> v:
          await prefs.setStringList(key, v);
      }
    }
  }

  /// Settings from a backup, with every value type-checked up front. Lists
  /// must be all strings; anything else is skipped. Null if absent.
  static Map<String, Object>? _settingsFrom(Object? raw) {
    if (raw is! Map) return null;
    final out = <String, Object>{};
    for (final entry in raw.entries) {
      final key = entry.key;
      final value = entry.value;
      if (key is! String) continue;
      if (value is bool || value is int || value is double || value is String) {
        out[key] = value as Object;
      } else if (value is List && value.every((e) => e is String)) {
        out[key] = List<String>.from(value);
      }
    }
    return out;
  }

  /// Builds the backup, then hands it to the system share sheet (native) —
  /// which on web falls back to a browser download, per share_plus.
  /// Returns false only when the user dismissed the sheet; platforms that
  /// can't report the outcome count as shared.
  Future<bool> exportViaShare() async {
    final json = await buildBackupJson();
    final bytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(json));
    final fileName = await buildBackupFileName();
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(bytes, name: fileName, mimeType: 'application/json'),
        ],
        fileNameOverrides: [fileName],
      ),
    );
    final shared = result.status != ShareResultStatus.dismissed;
    if (shared) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        lastExportPrefKey,
        DateTime.now().toIso8601String(),
      );
    }
    return shared;
  }

  /// When the user last shared a backup file out of the app.
  static const lastExportPrefKey = 'last_backup_export_at';

  /// Opens the file picker for a `.daily.json` backup and restores it.
  /// Returns false if the user cancelled the picker.
  Future<bool> importViaFilePicker() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    // file_picker 12 stable returns the picked files (empty if cancelled).
    final file = result.isEmpty ? null : result.first;
    if (file == null) return false;

    final bytes = await file.readAsBytes();
    await restoreFromJson(parseBackupBytes(bytes));
    return true;
  }

  /// Largest backup accepted. Real ones are a few hundred KB.
  static const maxBackupBytes = 20 * 1024 * 1024;

  /// Turns a picked file into a backup map, or throws a
  /// [BackupSchemaException] with a plain reason. Nothing is touched
  /// until the file has passed these checks.
  static Map<String, dynamic> parseBackupBytes(List<int> bytes) {
    if (bytes.isEmpty) {
      throw BackupSchemaException('The file is empty.');
    }
    if (bytes.length > maxBackupBytes) {
      throw BackupSchemaException('The file is too big to be a Wird backup.');
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(bytes));
    } catch (_) {
      throw BackupSchemaException(
        'This file is not a Wird backup (it could not be read).',
      );
    }
    if (decoded is! Map<String, dynamic> || decoded['schemaVersion'] is! int) {
      throw BackupSchemaException('This file is not a Wird backup.');
    }
    return decoded;
  }

  // ---- Automated monthly local backups (Item 1.27b) ----

  static const _lastBackupPrefKey = 'last_local_backup_at';
  static const _backupIntervalDays = 30;
  static const _keepBackups = 3;

  /// When the last automatic local backup was written, or null if never.
  Future<DateTime?> lastLocalBackupAt() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_lastBackupPrefKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  /// Writes a timestamped backup into the app-documents `wird_backups/`
  /// folder, keeping only the newest [_keepBackups], and records the time.
  /// No-op on web (no app-documents dir); returns the file path or null.
  Future<String?> writeLocalBackup() async {
    if (kIsWeb) return null;
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/wird_backups');
    if (!await dir.exists()) await dir.create(recursive: true);

    final json = await buildBackupJson();
    final bytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(json));
    final file = File('${dir.path}/${await buildBackupFileName()}');
    await file.writeAsBytes(bytes);

    // Rotate: keep the newest [_keepBackups] by filename (dates sort
    // lexically), delete the rest.
    final backups =
        (await dir.list().toList())
            .whereType<File>()
            .where((f) => f.path.endsWith('.json'))
            .toList()
          ..sort((a, b) => b.path.compareTo(a.path));
    for (final old in backups.skip(_keepBackups)) {
      try {
        await old.delete();
      } catch (_) {
        // Best-effort cleanup — a locked/removed file must not fail backup.
      }
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastBackupPrefKey, DateTime.now().toIso8601String());
    return file.path;
  }

  /// Launch-time guard: writes a local backup if none exists or the last
  /// was more than [_backupIntervalDays] ago. Returns true if it wrote one.
  /// Never throws — backup must never block or crash startup.
  Future<bool> maybeRunMonthlyBackup() async {
    if (kIsWeb) return false;
    try {
      final last = await lastLocalBackupAt();
      if (last != null &&
          DateTime.now().difference(last).inDays < _backupIntervalDays) {
        return false;
      }
      return (await writeLocalBackup()) != null;
    } catch (_) {
      return false;
    }
  }
}

List<Map<String, dynamic>> _list(Map<String, dynamic> json, String key) {
  return (json[key] as List? ?? const []).cast<Map<String, dynamic>>();
}
