import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/notifications/notification_plan.dart';

void main() {
  test('quiet hours compare local clock time, even for a UTC input', () {
    final local = DateTime(2026, 12, 8, 23, 30);
    final moved = moveOutOfQuietHours(local.toUtc(), 22 * 60, 6 * 60);
    expect(moved, DateTime(2026, 12, 9, 6, 0));
  });
}
