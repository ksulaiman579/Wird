import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/db/database.dart';

import '../generated_migrations/schema.dart';

// Schema snapshots live in drift_schemas/. After bumping schemaVersion:
//   dart run drift_dev schema dump lib/core/db/database.dart drift_schemas/
//   dart run drift_dev schema generate drift_schemas/ test/generated_migrations/
// then add a `runMigrationAndValidate` test from the previous version.
// Versions 1–6 predate snapshots and can't be reconstructed.
void main() {
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('the live schema matches the v9 snapshot', () async {
    final schema = await verifier.schemaAt(9);
    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 9);
    await db.close();
  });

  test('upgrading from v8 adds programme tables and keeps learning data', () async {
    final schema = await verifier.schemaAt(8);
    schema.rawDatabase.execute(
      "INSERT INTO srs_items (content_type, content_key, order_index, "
      "word_count, status, ease_factor, interval_days, repetitions, "
      "learning_step) VALUES ('quran', 'q:1:1', 0, 4, 'learning', 2.5, 3, 2, 0)",
    );
    schema.rawDatabase.execute(
      "INSERT INTO review_logs (item_id, reviewed_at, grade, interval_before, interval_after) "
      "VALUES (1, 1700000000, 4, 1, 3)",
    );
    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 9);
    final items = await db.select(db.srsItems).get();
    expect(items.single.intervalDays, 3);
    expect(await db.select(db.reviewLogs).get(), hasLength(1));
    expect(await db.select(db.programmes).get(), isEmpty);
    await db.close();
  });

  test('upgrading from v7 adds the indexes and keeps data', () async {
    final schema = await verifier.schemaAt(7);
    schema.rawDatabase.execute(
      "INSERT INTO srs_items (content_type, content_key, order_index, "
      "word_count, status, ease_factor, interval_days, repetitions, "
      "learning_step) VALUES ('quran', 'q:1:1', 0, 4, 'new', 2.5, 0, 0, 0)",
    );
    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 9);
    expect(await db.select(db.srsItems).get(), hasLength(1));
    await db.close();
  });

  test('foreign keys are on: a log for a missing item is rejected', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await expectLater(
      db.into(db.reviewLogs).insert(ReviewLogsCompanion.insert(
            itemId: 999,
            reviewedAt: DateTime(2026, 1, 1),
            grade: 4,
            intervalBefore: 1,
            intervalAfter: 3,
          )),
      throwsA(isA<SqliteException>()),
    );
  });
}
