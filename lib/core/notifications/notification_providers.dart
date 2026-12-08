import 'dart:ui' show Locale;

import 'package:wird/l10n/gen/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../adhkar/adhkar_window.dart';
import '../db/database.dart';
import '../gamification/streak_row.dart';
import 'location_prefs.dart';
import 'notification_plan.dart';
import 'notification_prefs.dart';
import 'notification_service.dart';
import 'prayer_method_prefs.dart';
import 'prayer_times_service.dart';
import '../calendar_math.dart';
import '../prefs/app_language_provider.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final prayerTimesServiceProvider = Provider<PrayerTimesService>((ref) {
  return PrayerTimesService();
});

/// Today's prayer times for whatever location/method is currently
/// selected — null if no location is set. Drives Settings' "source"
/// indicator (M7.3): whether the last lookup used the online AlAdhan
/// calendar or the offline `adhan_dart` fallback.
final prayerTimesPreviewProvider = FutureProvider<DailyPrayerTimes?>((
  ref,
) async {
  final location = await ref.watch(locationProvider.future);
  if (location == null) return null;

  final methodOverride = await ref.watch(prayerMethodOverrideProvider.future);
  return ref
      .read(prayerTimesServiceProvider)
      .timesFor(
        date: DateTime.now(),
        latitude: location.lat,
        longitude: location.lng,
        countryCode: location.countryCode,
        methodOverride: methodOverride,
      );
});

/// Today's five prayer times exactly as the adhan reminders use them:
/// the shown (online or offline) Fajr/Asr plus the offline others, same
/// method. Null when no city is set. Manual times are shown by Settings
/// itself, so they are not handled here.
final todayPrayerTimesProvider = FutureProvider<Map<Salah, DateTime>?>((
  ref,
) async {
  final location = await ref.watch(locationProvider.future);
  final shown = await ref.watch(prayerTimesPreviewProvider.future);
  if (location == null || shown == null) return null;
  final methodOverride = await ref.watch(prayerMethodOverrideProvider.future);
  return {
    ...calculateAllPrayersOffline(
      date: DateTime.now(),
      latitude: location.lat,
      longitude: location.lng,
      method: calculationMethodFor(
        location.countryCode,
        override: methodOverride,
      ),
    ),
    Salah.fajr: shown.fajr,
    Salah.asr: shown.asr,
  };
});

/// Recomputes the rolling notification window and reschedules it — call
/// this at app launch and whenever notification prefs or the selected
/// location change (native only; the plan gates the whole feature behind
/// `kIsWeb == false`, so this is a no-op on web).
///
/// [ref] is `dynamic` because callers pass either a [Ref] (from a
/// provider) or a [WidgetRef] (from a `ConsumerState`) — both expose the
/// same `read`/`read(...future)` calls used below, but neither is a
/// supertype of the other, so no single Riverpod type covers both.
Future<void> rescheduleNotifications(dynamic ref) async {
  if (kIsWeb) return;

  // Typed locals: `ref` is dynamic, so everything read from it was dynamic
  // too — the drift `where` closure below then failed a runtime type check
  // and every reschedule threw (silently), so nothing was ever scheduled.
  final NotificationPrefs prefs = await ref.read(
    notificationPrefsProvider.future,
  );
  final SelectedLocation? location = await ref.read(locationProvider.future);
  final int? methodOverride = await ref.read(
    prayerMethodOverrideProvider.future,
  );
  final AppDatabase db = ref.read(appDatabaseProvider);
  final PrayerTimesService prayerService = ref.read(prayerTimesServiceProvider);

  // Nothing is scheduled (and no permission is asked) until setup is
  // finished — a fresh install shouldn't open with a prompt (WQA-012).
  if ((await db.select(db.userProfiles).get()).isEmpty) return;

  final now = DateTime.now();
  final today = dateOnly(now);

  final fajrTimes = <DateTime>[];
  final asrTimes = <DateTime>[];
  // All-five prayer times per day — only computable with a real location;
  // used for adhan reminders (buildAdhanPlan). Left empty when no city is
  // set, in which case adhan reminders are simply not scheduled.
  final allPrayerTimes = <Map<Salah, DateTime>>[];
  for (var day = 0; day < rollingWindowDays; day++) {
    final date = addCalendarDays(today, day);
    if (prefs.useManualTimes) {
      // Manual times (U9): user-entered minutes-since-midnight, no location
      // needed. Drives both adhkar (Fajr/Asr) and the full adhan set.
      DateTime at(int minutes) => DateTime(
        date.year,
        date.month,
        date.day,
        minutes ~/ 60,
        minutes % 60,
      );
      final manual = prefs.manualMinutesBySalah;
      fajrTimes.add(at(manual[Salah.fajr]!));
      asrTimes.add(at(manual[Salah.asr]!));
      allPrayerTimes.add({
        for (final entry in manual.entries) entry.key: at(entry.value),
      });
    } else if (location == null) {
      // No city picked — fixed fallback times, per the plan.
      fajrTimes.add(DateTime(date.year, date.month, date.day, 6, 0));
      asrTimes.add(DateTime(date.year, date.month, date.day, 17, 0));
    } else {
      final times = await prayerService.timesFor(
        date: date,
        latitude: location.lat,
        longitude: location.lng,
        countryCode: location.countryCode,
        methodOverride: methodOverride,
      );
      fajrTimes.add(times.fajr);
      asrTimes.add(times.asr);
      // Same method as the shown times, and the shown Fajr/Asr themselves,
      // so the adhan never fires at a different minute than the app shows.
      allPrayerTimes.add({
        ...calculateAllPrayersOffline(
          date: date,
          latitude: location.lat,
          longitude: location.lng,
          method: calculationMethodFor(
            location.countryCode,
            override: methodOverride,
          ),
        ),
        Salah.fajr: times.fajr,
        Salah.asr: times.asr,
      });
    }
  }

  final dayKey = dayKeyFor(now);
  final session = await (db.select(
    db.dailySessions,
  )..where((t) => t.day.equals(dayKey))).getSingleOrNull();
  final streakRow = await db.select(db.streakState).getSingleOrNull();

  final texts = await _textsForAppLanguage(ref);
  final plan = buildNotificationPlan(
    texts: texts,
    now: now,
    fajrTimes: fajrTimes,
    asrTimes: asrTimes,
    dailyReminderHour: prefs.dailyReminderHour,
    dailyReminderMinute: prefs.dailyReminderMinute,
    dailyReminderEnabled: prefs.dailyReminderEnabled,
    adhkarMorningEnabled: prefs.adhkarMorningEnabled,
    adhkarEveningEnabled: prefs.adhkarEveningEnabled,
    streakAtRiskEnabled: prefs.streakAtRiskEnabled,
    todayPortionCompleted: session?.completed ?? false,
    currentStreak: liveStreakOf(streakRow),
    quietStartMinutes: prefs.quietHoursEnabled ? prefs.quietStartMinutes : null,
    quietEndMinutes: prefs.quietHoursEnabled ? prefs.quietEndMinutes : null,
  );

  // Adhan reminders (5H): only when a location is set (real prayer times
  // required) and a tone is selected. Appended to the same plan so the
  // service's cancel-all + reschedule covers them too.
  if ((location != null || prefs.useManualTimes) &&
      allPrayerTimes.length == rollingWindowDays) {
    plan.addAll(
      buildAdhanPlan(
        texts: texts,
        now: now,
        prayerTimes: allPrayerTimes,
        toneEnabled: prefs.adhanTone != AdhanTone.none,
        enabled: {
          Salah.fajr: prefs.adhanFajr,
          Salah.dhuhr: prefs.adhanDhuhr,
          Salah.asr: prefs.adhanAsr,
          Salah.maghrib: prefs.adhanMaghrib,
          Salah.isha: prefs.adhanIsha,
        },
      ),
    );
  }

  final NotificationService service = ref.read(notificationServiceProvider);
  await service.reschedule(plan);

  // M14.4: an ongoing adhkar notification from the window that just
  // ended (e.g. this morning's) doesn't auto-dismiss — clear it now that
  // we know which window is current. Best-effort: only actually catches
  // the transition when the app is opened (or notification prefs/location
  // change) after the boundary, since there's no background trigger for
  // the exact moment it happens.
  final currentPeriod = adhkarPeriodFor(
    now,
    fajr: fajrTimes.first,
    asr: asrTimes.first,
  );
  await service.cancel(staleAdhkarNotificationId(currentPeriod));
}

/// Notification texts in the app's language. Built from the saved
/// language code, since this runs without a BuildContext (M30.1).
Future<NotificationTexts> _textsForAppLanguage(dynamic ref) async {
  try {
    final String code = await ref.read(appLanguageProvider.future);
    final l = lookupAppLocalizations(Locale(code));
    return NotificationTexts(
      salahName: (s) => switch (s) {
        Salah.fajr => l.prayerFajr,
        Salah.dhuhr => l.prayerDhuhr,
        Salah.asr => l.prayerAsr,
        Salah.maghrib => l.prayerMaghrib,
        Salah.isha => l.prayerIsha,
      },
      adhanTitle: l.notifAdhanTitle,
      adhanBody: l.notifAdhanBody,
      dailyTitle: l.notifDailyTitle,
      dailyBody: l.notifDailyBody,
      morningTitle: l.exploreMorningAdhkarTitle,
      morningBody: l.notifMorningBody,
      eveningTitle: l.exploreEveningAdhkarTitle,
      eveningBody: l.notifEveningBody,
      streakTitle: l.notifStreakTitle,
      streakBody: l.notifStreakBody,
      streakBodyNone: l.notifStreakBodyNone,
    );
  } catch (_) {
    return NotificationTexts.english;
  }
}
