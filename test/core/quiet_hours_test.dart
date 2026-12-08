import 'package:flutter_test/flutter_test.dart';
import 'package:wird/core/gamification/achievements.dart';
import 'package:wird/core/notifications/notification_plan.dart';

void main() {
  group('moveOutOfQuietHours', () {
    test('window crossing midnight: late evening moves to next morning', () {
      final r = moveOutOfQuietHours(DateTime(2026, 11, 29, 23, 0), 22 * 60, 6 * 60);
      expect(r, DateTime(2026, 11, 30, 6, 0));
    });
    test('window crossing midnight: early morning moves to same-day end', () {
      final r = moveOutOfQuietHours(DateTime(2026, 11, 29, 3, 0), 22 * 60, 6 * 60);
      expect(r, DateTime(2026, 11, 29, 6, 0));
    });
    test('outside the window is unchanged', () {
      final at = DateTime(2026, 11, 29, 20, 0);
      expect(moveOutOfQuietHours(at, 22 * 60, 6 * 60), at);
    });
    test('daytime window', () {
      final r = moveOutOfQuietHours(DateTime(2026, 11, 29, 13, 15), 13 * 60, 14 * 60);
      expect(r, DateTime(2026, 11, 29, 14, 0));
    });
    test('equal start and end means off', () {
      final at = DateTime(2026, 11, 29, 13, 15);
      expect(moveOutOfQuietHours(at, 600, 600), at);
    });
  });

  test('recall badges unlock per track from retained items', () {
    final rules = buildAchievementRules();
    final r = rules.firstWhere((x) => x.id == 'recall_hadith_5');
    expect(r.isUnlocked(const AchievementStats(retainedByTrack: {'hadith': 4})), isFalse);
    expect(r.isUnlocked(const AchievementStats(retainedByTrack: {'hadith': 5})), isTrue);
    expect(r.isUnlocked(const AchievementStats(retainedByTrack: {'dua': 9})), isFalse);
  });
}
