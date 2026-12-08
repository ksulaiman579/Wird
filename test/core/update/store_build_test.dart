// Run with --dart-define=WIRD_STORE_BUILD=true to prove the store build
// never offers a self-update; without it the normal Android rule applies.
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/build_flags.dart';
import 'package:wird/core/update/app_update_service.dart';

void main() {
  test('self-update is off in a store build', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final svc = AppUpdateService();
    expect(svc.supportsInAppUpdate, !kStoreBuild);
  });
}
