import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:wird/core/backup/backup_service.dart';
import 'package:wird/core/db/database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late BackupService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'dark',
      'ease_back_until': '2026-01-05',
    });
    db = AppDatabase(NativeDatabase.memory());
    service = BackupService(db);

    await db.into(db.userProfiles).insert(
          UserProfilesCompanion.insert(name: 'Test User', createdAt: DateTime(2026, 1, 1)),
        );
    await db.into(db.userPlans).insert(
          UserPlansCompanion.insert(
            id: const Value(1),
            scope: 'quran',
            dailyMinutes: 20,
            createdAt: DateTime(2026, 1, 1),
          ),
        );
    await db.into(db.srsItems).insert(
          SrsItemsCompanion.insert(
            contentType: 'quran',
            contentKey: 'q:1:1-2',
            orderIndex: 0,
            wordCount: 8,
            status: const Value('review'),
            dueDate: Value(DateTime(2026, 1, 10)),
          ),
        );
    final itemId = await db.into(db.srsItems).insert(
          SrsItemsCompanion.insert(
            contentType: 'quran',
            contentKey: 'q:1:3-4',
            orderIndex: 1,
            wordCount: 10,
          ),
        );
    await db.into(db.reviewLogs).insert(
          ReviewLogsCompanion.insert(
            itemId: itemId,
            reviewedAt: DateTime(2026, 1, 5),
            grade: 4,
            intervalBefore: 1,
            intervalAfter: 3,
          ),
        );
    await db.into(db.dailySessions).insert(
          DailySessionsCompanion.insert(
            day: '2026-01-05',
            newItemsPlanned: 2,
            reviewsPlanned: 1,
            completed: const Value(true),
          ),
        );
    await db.into(db.achievements).insert(
          AchievementsCompanion.insert(
            achievementId: 'first_ayah',
            unlockedAt: DateTime(2026, 1, 2),
          ),
        );
    await db.into(db.streakState).insert(
          StreakStateCompanion.insert(
            id: const Value(1),
            currentStreak: const Value(3),
            longestStreak: const Value(5),
            freezeTokens: const Value(1),
            lastCompletedDay: Value(DateTime(2026, 1, 5)),
          ),
        );
    await db.into(db.duaSelections).insert(
          DuaSelectionsCompanion.insert(duaId: 'hm-1', addedAt: DateTime(2026, 1, 3)),
        );
    await db.into(db.downloadState).insert(
          DownloadStateCompanion.insert(
            surahNumber: const Value(1),
            status: const Value('downloaded'),
            quality: const Value('128kbps'),
            reciter: const Value('Husary_128kbps'),
            progress: const Value(1.0),
          ),
        );
    await db.into(db.bookmarks).insert(
          BookmarksCompanion.insert(
            contentType: 'quran',
            contentKey: 'q:2:255',
            createdAt: DateTime(2026, 1, 4),
          ),
        );
    await db.into(db.tasbihSessions).insert(
          TasbihSessionsCompanion.insert(
            presetLabel: '33-33-34',
            targetCount: 100,
            completedCount: 100,
            completedAt: DateTime(2026, 1, 4),
          ),
        );
  });

  tearDown(() => db.close());

  Future<void> seedProgramme() async {
    final pid = await db.into(db.programmes).insert(ProgrammesCompanion.insert(
          name: 'Mine', kind: 'custom', createdAt: DateTime(2026, 11, 1)));
    await db.into(db.programmeTracks).insert(ProgrammeTracksCompanion.insert(
        programmeId: pid, track: 'dua', dailyNewTarget: 3));
    await db.into(db.programmeItems).insert(ProgrammeItemsCompanion.insert(
        programmeId: pid, track: 'dua', contentKey: 'hm-12', position: 0,
        workloadUnits: 4, addedAt: DateTime(2026, 11, 1)));
    await db.into(db.itemAttempts).insert(ItemAttemptsCompanion.insert(
        track: 'dua', contentKey: 'hm-12', at: DateTime(2026, 11, 2), kind: 'recall', accuracy: 0.8));
    await db.into(db.shababProgress).insert(ShababProgressCompanion.insert(
        videoId: 'abc', positionSec: const Value(95), updatedAt: DateTime(2026, 11, 3)));
  }

  test('programmes, attempts and Shabab progress survive export -> wipe -> import', () async {
    await seedProgramme();
    final json = await service.buildBackupJson();
    expect(json['schemaVersion'], 2);
    await db.delete(db.programmeItems).go();
    await db.delete(db.programmeTracks).go();
    await db.delete(db.itemAttempts).go();
    await db.delete(db.shababProgress).go();
    await db.delete(db.programmes).go();
    await service.restoreFromJson(json);
    expect(await db.select(db.programmes).get(), hasLength(1));
    expect((await db.select(db.programmeTracks).get()).single.dailyNewTarget, 3);
    expect((await db.select(db.programmeItems).get()).single.contentKey, 'hm-12');
    expect((await db.select(db.itemAttempts).get()).single.accuracy, 0.8);
    expect((await db.select(db.shababProgress).get()).single.positionSec, 95);
  });

  test('a version 1 backup (no programmes) restores and keeps current programmes', () async {
    await seedProgramme();
    final json = await service.buildBackupJson();
    json['schemaVersion'] = 1;
    for (final k in ['programmes', 'programmeTracks', 'programmeItems', 'itemAttempts', 'shababProgress']) {
      json.remove(k);
    }
    await service.restoreFromJson(json);
    expect(await db.select(db.programmes).get(), hasLength(1));
    expect(await db.select(db.itemAttempts).get(), hasLength(1));
  });

  test('export -> wipe -> import restores identical table state', () async {
    final json = await service.buildBackupJson();

    final before = await _snapshot(db);

    // Wipe everything (simulating a fresh install / reset) before restoring.
    await db.delete(db.reviewLogs).go();
    await db.delete(db.srsItems).go();
    await db.delete(db.dailySessions).go();
    await db.delete(db.achievements).go();
    await db.delete(db.streakState).go();
    await db.delete(db.duaSelections).go();
    await db.delete(db.downloadState).go();
    await db.delete(db.userPlans).go();
    await db.delete(db.userProfiles).go();
    await db.delete(db.bookmarks).go();
    await db.delete(db.tasbihSessions).go();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    await service.restoreFromJson(json);

    final after = await _snapshot(db);
    expect(after, before);
    expect(after['bookmarks'], hasLength(1));
    expect(after['tasbihSessions'], hasLength(1));

    final restoredPrefs = await SharedPreferences.getInstance();
    expect(restoredPrefs.getString('theme_mode'), 'dark');
    expect(restoredPrefs.getString('ease_back_until'), '2026-01-05');
  });

  test('download state is device-specific and never restored', () async {
    final json = await service.buildBackupJson();
    expect(json.containsKey('downloadState'), isFalse);

    // Even an older backup that carried it doesn't bring it back.
    json['downloadState'] = (await db.select(db.downloadState).get())
        .map((r) => r.toJson())
        .toList();
    await db.delete(db.downloadState).go();
    await service.restoreFromJson(json);
    expect(await db.select(db.downloadState).get(), isEmpty);
  });

  test('an older backup without bookmarks keeps the current ones', () async {
    final json = await service.buildBackupJson()
      ..remove('bookmarks')
      ..remove('tasbihSessions');
    await service.restoreFromJson(json);
    expect(await db.select(db.bookmarks).get(), hasLength(1));
    expect(await db.select(db.tasbihSessions).get(), hasLength(1));
  });

  test('a bad settings value is skipped, the rest still restore', () async {
    final json = await service.buildBackupJson();
    (json['settings'] as Map)['broken_list'] = [1, 2, 3];
    await service.restoreFromJson(json);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_mode'), 'dark');
    expect(prefs.containsKey('broken_list'), isFalse);
  });

  test('restoreFromJson rejects a newer schema version', () async {
    final json = await service.buildBackupJson();
    json['schemaVersion'] = backupSchemaVersion + 1;

    expect(
      () => service.restoreFromJson(json),
      throwsA(isA<BackupSchemaException>()),
    );
  });
}

Future<Map<String, dynamic>> _snapshot(AppDatabase db) async {
  return {
    'userProfiles': (await db.select(db.userProfiles).get()).map((r) => r.toJson()).toList(),
    'userPlans': (await db.select(db.userPlans).get()).map((r) => r.toJson()).toList(),
    'srsItems': (await db.select(db.srsItems).get()).map((r) => r.toJson()).toList(),
    'reviewLogs': (await db.select(db.reviewLogs).get()).map((r) => r.toJson()).toList(),
    'dailySessions': (await db.select(db.dailySessions).get()).map((r) => r.toJson()).toList(),
    'achievements': (await db.select(db.achievements).get()).map((r) => r.toJson()).toList(),
    'streakState': (await db.select(db.streakState).get()).map((r) => r.toJson()).toList(),
    'duaSelections': (await db.select(db.duaSelections).get()).map((r) => r.toJson()).toList(),
    'bookmarks': (await db.select(db.bookmarks).get()).map((r) => r.toJson()).toList(),
    'tasbihSessions': (await db.select(db.tasbihSessions).get()).map((r) => r.toJson()).toList(),
  };
}
