import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'notification_plan.dart';

/// Best-effort zone for an OS zone id the tz database doesn't know.
/// Whole-hour offsets map to `Etc/GMT±N` (note the inverted sign); anything
/// else falls back to UTC.
tz.Location _fixedOffsetZone(Duration offset) {
  if (offset.inMinutes % 60 == 0) {
    final h = offset.inHours;
    final name = h == 0 ? 'Etc/UTC' : 'Etc/GMT${h > 0 ? '-' : '+'}${h.abs()}';
    try {
      return tz.getLocation(name);
    } catch (_) {}
  }
  return tz.UTC;
}

const dailyReminderChannelId = 'daily_reminder';
const adhkarMorningChannelId = 'adhkar_morning';
const adhkarEveningChannelId = 'adhkar_evening';
// The adhan is played by an in-app player (see AdhanPlayingScreen) so it can
// be silenced with one tap — the notification itself is SILENT and uses a
// full-screen intent to surface the player. A channel's sound is locked at
// creation, so this silent channel gets a fresh id (…_v3); older adhan
// channels (which carried the now-unwanted channel sound) are deleted on init.
const adhanChannelId = 'adhan_reminder_v3';
const _legacyAdhanChannelIds = ['adhan_reminder', 'adhan_reminder_v2'];

/// Android raw-resource name (android/app/src/main/res/raw/adhan.ogg) used
/// as the adhan channel's notification sound. Bundled CC0 recording — see
/// DATA_SOURCES.md.
const adhanSoundResource = 'adhan';

/// `streakAtRisk` is a same-channel variant of the daily reminder (per
/// the plan), not a separate Android channel.
String channelIdFor(NotificationChannel channel) => switch (channel) {
      NotificationChannel.dailyReminder ||
      NotificationChannel.streakAtRisk =>
        dailyReminderChannelId,
      NotificationChannel.adhkarMorning => adhkarMorningChannelId,
      NotificationChannel.adhkarEvening => adhkarEveningChannelId,
      NotificationChannel.adhan => adhanChannelId,
    };

/// Native only — `flutter_local_notifications` has no meaningful web
/// support; the plan gates this whole feature behind `kIsWeb == false` at
/// the call sites. Untested at runtime in this container (no device to
/// exercise real scheduling/permission requests against) — see
/// `notification_plan.dart`'s pure logic for what's actually verified.
class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  /// How many notifications are scheduled (self-test report).
  Future<int> pendingCount() async =>
      (await _plugin.pendingNotificationRequests()).length;

  /// Called with a notification's `payload` (a router path) when the user
  /// taps it — wire this to `router.go(payload)` at app start.
  void Function(String payload)? onSelectPayload;

  Future<void> init() async {
    tzdata.initializeTimeZones();
    final timezone = await FlutterTimezone.getLocalTimezone();
    try {
      tz.setLocalLocation(tz.getLocation(timezone.identifier));
    } catch (_) {
      // Unknown zone id from the OS: fall back to a fixed-offset zone rather
      // than throwing and leaving nothing scheduled at all.
      tz.setLocalLocation(_fixedOffsetZone(DateTime.now().timeZoneOffset));
    }

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();
    await _plugin.initialize(
      settings: const InitializationSettings(android: androidInit, iOS: iosInit),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload != null) onSelectPayload?.call(payload);
      },
    );

    // A tap that cold-starts the app (incl. the full-screen adhan intent)
    // doesn't go through onDidReceiveNotificationResponse — read it here.
    final launch = await _plugin.getNotificationAppLaunchDetails();
    final launchPayload = launch?.notificationResponse?.payload;
    if ((launch?.didNotificationLaunchApp ?? false) && launchPayload != null) {
      onSelectPayload?.call(launchPayload);
    }

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      // No permission prompt here: it's asked only once there is something
      // to schedule (see [reschedule]), not on a fresh install (WQA-012).
      // Drop older adhan channels so their locked channel-sound can't linger.
      for (final id in _legacyAdhanChannelIds) {
        await android.deleteNotificationChannel(channelId: id);
      }
      for (final channel in const [
        AndroidNotificationChannel(
          dailyReminderChannelId,
          'Daily reminder',
          description: 'Your daily memorization reminder.',
        ),
        // Low importance + no sound/vibration (M14.4): these are ongoing
        // "haven't done this yet today" markers, not attention-grabbing
        // alerts — the equivalent of a persistent to-do, not a ping.
        AndroidNotificationChannel(
          adhkarMorningChannelId,
          'Morning adhkar',
          description: 'A silent reminder while morning adhkar is unread.',
          importance: Importance.low,
          playSound: false,
          enableVibration: false,
        ),
        AndroidNotificationChannel(
          adhkarEveningChannelId,
          'Evening adhkar',
          description: 'A silent reminder while evening adhkar is unread.',
          importance: Importance.low,
          playSound: false,
          enableVibration: false,
        ),
        // High importance so it can use a full-screen intent, but SILENT —
        // the adhan audio comes from the in-app player, not the channel.
        AndroidNotificationChannel(
          adhanChannelId,
          'Adhan (prayer times)',
          description: 'Surfaces the adhan player at your prayer times.',
          importance: Importance.high,
          playSound: false,
        ),
      ]) {
        await android.createNotificationChannel(channel);
      }
    }

  }

  /// Asks for permission to show notifications. Called only when there are
  /// reminders to schedule, so a new user isn't prompted before choosing
  /// any (WQA-012). The system shows the dialog at most once or twice.
  Future<void> _requestPermission() async {
    try {
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
      await _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    } catch (_) {}
  }

  /// Cancels everything pending and schedules [plan] fresh — simpler than
  /// diffing against what's already scheduled, per the plan's chosen
  /// "cancel-all + reschedule on every launch/settings change" strategy.
  /// Reminders use `inexactAllowWhileIdle` (±minutes is fine). The adhan
  /// uses an exact alarm when Android allows it — inexact let it fire up to
  /// an hour late (audit WQA-024); without the permission it falls back.
  Future<void> reschedule(List<PlannedNotification> plan) async {
    await _plugin.cancelAll();
    if (plan.isNotEmpty) await _requestPermission();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    var exactAllowed = false;
    try {
      exactAllowed = await android?.canScheduleExactNotifications() ?? false;
    } catch (_) {}
    for (final notification in plan) {
      final channelId = channelIdFor(notification.channel);
      final isAdhkar = notification.channel == NotificationChannel.adhkarMorning ||
          notification.channel == NotificationChannel.adhkarEvening;
      final isAdhan = notification.channel == NotificationChannel.adhan;
      final details = NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            channelId,
            importance: isAdhan
                ? Importance.high
                : isAdhkar
                    ? Importance.low
                    : Importance.defaultImportance,
            priority: isAdhan
                ? Priority.high
                : isAdhkar
                    ? Priority.low
                    : Priority.defaultPriority,
            // Adhan is silent here — the in-app AdhanPlayingScreen plays the
            // call so it stays tap-to-silenceable. A full-screen intent
            // surfaces that screen (auto-launches it on the lock screen).
            playSound: !isAdhkar && !isAdhan,
            fullScreenIntent: isAdhan,
            category: isAdhan ? AndroidNotificationCategory.alarm : null,
            enableVibration: !isAdhkar,
            // Ongoing/non-dismissible (M14.4): cleared explicitly, either
            // when the user completes that period's adhkar or the next
            // reschedule finds the window has moved on — never by the
            // user swiping it away, which would defeat the "haven't done
            // this yet" purpose.
            ongoing: isAdhkar,
            autoCancel: !isAdhkar,
          ),
          iOS: DarwinNotificationDetails(
            sound: isAdhan ? 'adhan.ogg' : null,
          ),
      );
      Future<void> schedule(AndroidScheduleMode mode) => _plugin.zonedSchedule(
            id: notification.id,
            title: notification.title,
            body: notification.body,
            scheduledDate:
                tz.TZDateTime.from(notification.scheduledAt, tz.local),
            notificationDetails: details,
            androidScheduleMode: mode,
            payload: notification.payload,
          );
      final mode = scheduleModeFor(notification.channel,
          exactAllowed: exactAllowed);
      try {
        await schedule(mode);
      } catch (_) {
        // Exact alarm refused (permission revoked mid-run): fall back so
        // the adhan still comes, if late, rather than not at all.
        if (mode == AndroidScheduleMode.inexactAllowWhileIdle) rethrow;
        await schedule(AndroidScheduleMode.inexactAllowWhileIdle);
      }
    }
  }

  /// Cancels one pending/shown notification by id — used to clear an
  /// adhkar notification once its period is completed or stale (M14.4).
  Future<void> cancel(int id) => _plugin.cancel(id: id);

  /// Cancels every notification currently on screen for [channel].
  Future<void> cancelShown(NotificationChannel channel) async {
    final channelId = channelIdFor(channel);
    final active = await _plugin.getActiveNotifications();
    for (final n in active) {
      if (n.channelId == channelId && n.id != null) {
        await _plugin.cancel(id: n.id!);
      }
    }
  }
}

/// Exact for the adhan when Android allows exact alarms; inexact for the
/// rest (and for the adhan when it doesn't). Pure so it can be unit-tested.
AndroidScheduleMode scheduleModeFor(
  NotificationChannel channel, {
  required bool exactAllowed,
}) =>
    channel == NotificationChannel.adhan && exactAllowed
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
