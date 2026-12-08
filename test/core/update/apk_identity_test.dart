import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/update/app_update_service.dart';
import 'package:wird/features/update/update_ui.dart';

void main() {
  const pkg = 'io.github.ksulaiman579.wird';
  Map<String, dynamic> app(int code, List<String> certs, [String p = pkg]) =>
      {'packageName': p, 'versionCode': code, 'certs': certs};

  group('checkApkIdentity', () {
    test('same app, newer, same key: accepted', () {
      expect(
        checkApkIdentity(installed: app(9, ['a']), downloaded: app(10, ['a']), expectedVersionCode: 10),
        isNull,
      );
    });
    test('different package refused', () {
      expect(checkApkIdentity(installed: app(9, ['a']), downloaded: app(10, ['a'], 'x.y')),
          contains('different app'));
    });
    test('downgrade or same version refused', () {
      expect(checkApkIdentity(installed: app(9, ['a']), downloaded: app(9, ['a'])), contains('not newer'));
      expect(checkApkIdentity(installed: app(9, ['a']), downloaded: app(8, ['a'])), contains('not newer'));
    });
    test('version other than the manifest refused', () {
      expect(
        checkApkIdentity(installed: app(9, ['a']), downloaded: app(11, ['a']), expectedVersionCode: 10),
        contains('expected version'),
      );
    });
    test('different signing key refused', () {
      expect(checkApkIdentity(installed: app(9, ['a']), downloaded: app(10, ['b'])), contains('different key'));
      expect(checkApkIdentity(installed: app(9, ['a']), downloaded: app(10, [])), contains('different key'));
    });
    test('key rotation: any shared certificate is enough', () {
      expect(checkApkIdentity(installed: app(9, ['old', 'new']), downloaded: app(10, ['new'])), isNull);
    });
    test('unreadable files refused', () {
      expect(checkApkIdentity(installed: null, downloaded: app(10, ['a'])), isNotNull);
      expect(checkApkIdentity(installed: app(9, ['a']), downloaded: null), contains('not a valid'));
    });
  });

  group('isUpdateSnoozed', () {
    final now = DateTime(2026, 11, 28, 12);
    String at(DateTime t, int code) => '$code:${t.millisecondsSinceEpoch}';
    test('same version within 3 days stays hidden', () {
      expect(isUpdateSnoozed(at(now.subtract(const Duration(days: 2)), 10), 10, now), isTrue);
    });
    test('after 3 days it shows again', () {
      expect(isUpdateSnoozed(at(now.subtract(const Duration(days: 4)), 10), 10, now), isFalse);
    });
    test('a newer version shows at once', () {
      expect(isUpdateSnoozed(at(now, 10), 11, now), isFalse);
    });
    test('missing or broken value never hides', () {
      expect(isUpdateSnoozed(null, 10, now), isFalse);
      expect(isUpdateSnoozed('junk', 10, now), isFalse);
    });
  });
}
