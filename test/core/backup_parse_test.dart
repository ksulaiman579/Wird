import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/backup/backup_service.dart';

void main() {
  List<int> b(String s) => utf8.encode(s);

  test('rejects empty, too big, not JSON and wrong shape', () {
    expect(
      () => BackupService.parseBackupBytes([]),
      throwsA(isA<BackupSchemaException>()),
    );
    expect(
      () => BackupService.parseBackupBytes(
        List.filled(BackupService.maxBackupBytes + 1, 32),
      ),
      throwsA(isA<BackupSchemaException>()),
    );
    expect(
      () => BackupService.parseBackupBytes(b('{broken')),
      throwsA(isA<BackupSchemaException>()),
    );
    expect(
      () => BackupService.parseBackupBytes(b('[1,2]')),
      throwsA(isA<BackupSchemaException>()),
    );
    expect(
      () => BackupService.parseBackupBytes(b('{"a":1}')),
      throwsA(isA<BackupSchemaException>()),
    );
  });

  test('accepts a well-formed backup header', () {
    expect(
      BackupService.parseBackupBytes(b('{"schemaVersion":1}')),
      containsPair('schemaVersion', 1),
    );
  });
}
