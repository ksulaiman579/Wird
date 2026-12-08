import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../quran_reader/quran_language_pack.dart';
import '../quran_reader/reader_prefs.dart';
import 'dart:async';

import '../../core/content/translation_pack_service.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';

import '../../core/diagnostics/crash_reporting.dart';
import '../../core/l10n/dates.dart';
import '../../core/audio/ayah_audio_urls.dart' show reciters;
import '../../core/backup/backup_service.dart';
import '../../core/backup/reset_service.dart';
import '../../core/db/database.dart';
import '../../core/prefs/app_language_provider.dart';
import '../../core/update/app_update_service.dart';
import '../update/update_ui.dart';
import '../../core/audio/adhan_player.dart';
import '../../core/notifications/notification_prefs.dart';
import '../../core/notifications/notification_providers.dart';
import '../../core/notifications/notification_plan.dart' show Salah;
import '../../core/notifications/prayer_method_prefs.dart';
import '../../core/notifications/prayer_times_service.dart'
    show PrayerTimeSource, calculationMethodNames;
import '../../core/theme/app_theme.dart';
import '../../core/theme/palette.dart';
import '../../core/theme/palette_provider.dart';
import '../../core/theme/theme_mode_provider.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';
import '../../shared/widgets/location_section.dart';
import '../today/today_providers.dart' show userPlanStreamProvider;
import 'plan_prefs.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

/// Plays the bundled adhan asset so the user can hear it before enabling
/// prayer reminders. Shows a persistent "Stop" SnackBar action so the
/// preview is tap-to-silenceable (U9); the player is disposed on stop, on
/// completion, or when the SnackBar is dismissed.
Future<void> _previewAdhan(BuildContext context) async {
  final player = newAdhanPlayer();
  final messenger = ScaffoldMessenger.of(context);
  var disposed = false;
  Future<void> stop() async {
    if (disposed) return;
    disposed = true;
    await player.stop();
    await player.dispose();
  }

  player.playerStateStream.listen((s) {
    if (s.processingState == ProcessingState.completed) {
      messenger.hideCurrentSnackBar();
      stop();
    }
  });
  try {
    await loadAdhan(player);
    await player.play();
    if (!context.mounted) {
      await stop();
      return;
    }
    final l = AppLocalizations.of(context);
    messenger
        .showSnackBar(
          SnackBar(
            content: Text(l.settingsPlayingAdhan),
            duration: const Duration(minutes: 5),
            action: SnackBarAction(label: l.commonStop, onPressed: stop),
          ),
        )
        .closed
        .then((_) => stop());
  } catch (e) {
    await stop();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).settingsPreviewError('$e'),
          ),
        ),
      );
    }
  }
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _exporting = false;
  bool _resetting = false;

  Future<void> _exportData() async {
    setState(() => _exporting = true);
    try {
      final db = ref.read(appDatabaseProvider);
      await BackupService(db).exportViaShare();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).settingsExportError('$e'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<bool> _confirm(String title, String message) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(AppLocalizations.of(ctx).commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(AppLocalizations.of(ctx).commonContinue),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<void> _confirmAndReset(ResetScope scope, String label) async {
    final l = AppLocalizations.of(context);
    final firstOk = await _confirm(
      l.settingsResetTitle(label),
      l.settingsResetFirstBody(label),
    );
    if (!firstOk || !mounted) return;

    final secondOk = await _confirm(
      l.settingsResetSure,
      l.settingsResetBody(label),
    );
    if (!secondOk || !mounted) return;

    setState(() => _resetting = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final backup = BackupService(db);
      // Always keep an on-device copy first, then offer the share sheet.
      // If the user dismisses the sheet, stop — never reset without the
      // backup they were promised (M26.7).
      await backup.writeLocalBackup();
      final shared = await backup.exportViaShare();
      if (!shared) return;
      await ResetService(db).reset(scope);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).settingsResetDone(label),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).settingsResetError('$e'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _resetting = false);
    }
  }

  Future<void> _rescheduleBestEffort() async {
    try {
      await rescheduleNotifications(ref);
    } catch (_) {
      // Best-effort — see app.dart's _initNotifications for the rationale.
    }
  }

  @override
  Widget build(BuildContext context) {
    final planAsync = ref.watch(userPlanStreamProvider);
    final plan = planAsync.value;
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);

    Widget card(List<Widget> children) => GlassCard(
      enableBlur: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: theme.textTheme.titleSmall),
    );

    return GlassScaffold(
      appBar: GlassAppBar(title: Text(l.settingsTitle)),
      body: ListView(
        children: [
          // Preferences
          SectionHeader(l.settingsLanguage),
          card(const [_LanguagePicker()]),
          SectionHeader(l.settingsTheme),
          card([
            const _ThemeModePicker(),
            const SizedBox(height: 16),
            label(l.settingsColour),
            const _PalettePicker(),
          ]),
          const SizedBox(height: 16),
          card(const [_FeedbackToggles()]),
          const SizedBox(height: 16),
          const _DateAndPrivacyCard(),

          // Learning
          SectionHeader(l.settingsPlan),
          card([
            if (plan != null && (plan.scope == 'quran' || plan.scope == 'both'))
              OutlinedButton(
                onPressed: () => context.push('/settings/edit-plan'),
                child: Text(l.planEditTitle),
              )
            else
              Text(
                l.settingsNoQuranSelection,
                style: theme.textTheme.bodySmall,
              ),
            const SizedBox(height: 16),
            label(l.readerReciter),
            if (plan != null)
              DropdownButton<String>(
                value: plan.reciter,
                isExpanded: true,
                items: [
                  for (final entry in reciters.entries)
                    DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (v) => v == null ? null : setReciter(ref, v),
              ),
          ]),

          // Notifications and prayer times
          SectionHeader(l.settingsNotifications),
          card([
            if (!kIsWeb)
              _NotificationsSection(onChanged: _rescheduleBestEffort)
            else
              Text(l.settingsWebNotifNote),
          ]),
          SectionHeader(l.settingsPrayerTimes),
          card(const [
            LocationSection(),
            SizedBox(height: 8),
            _PrayerMethodPicker(),
            _PrayerSourceIndicator(),
            _TodayPrayerTimes(),
          ]),

          // Storage
          SectionHeader(l.settingsBackup),
          card([
            OutlinedButton.icon(
              icon: _exporting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const AppIcon(WirdSymbol.backup, size: 20),
              label: Text(l.settingsExportData),
              onPressed: _exporting ? null : _exportData,
            ),
            // Wird is offline-only: backups are local export/import.
            if (!kIsWeb)
              FutureBuilder<DateTime?>(
                future: BackupService(
                  ref.read(appDatabaseProvider),
                ).lastLocalBackupAt(),
                builder: (context, snap) {
                  final last = snap.data;
                  final text = last == null
                      ? l.settingsBackupsMonthly
                      : l.backupLastAuto(formatDateLocalized(context, last));
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(text, style: theme.textTheme.bodySmall),
                  );
                },
              ),
          ]),
          const SizedBox(height: 16),
          const _UpdateTile(),

          // About
          SectionHeader(l.aboutTitle),
          GlassCard(
            enableBlur: false,
            onTap: () => context.push('/settings/about'),
            child: Row(
              children: [
                const AppIcon(WirdSymbol.about),
                const SizedBox(width: 12),
                Expanded(child: Text(l.settingsAboutDataSources)),
                AppIcon(
                  WirdSymbol.chevronRight,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),

          // Reset — kept apart, near the end.
          SectionHeader(l.settingsResetProgress),
          card([
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (scope, name) in [
                  (ResetScope.quran, l.quranTitle),
                  (ResetScope.hadith, l.navHadith),
                  (ResetScope.dua, l.duasTitle),
                ])
                  OutlinedButton(
                    onPressed: _resetting
                        ? null
                        : () => _confirmAndReset(scope, name),
                    child: Text(l.settingsResetChip(name)),
                  ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                    side: BorderSide(color: theme.colorScheme.error),
                  ),
                  onPressed: _resetting
                      ? null
                      : () => _confirmAndReset(ResetScope.full, l.commonAll),
                  child: Text(l.settingsResetEverything),
                ),
              ],
            ),
          ]),

          // Advanced
          const SizedBox(height: 16),
          Center(
            child: TextButton.icon(
              onPressed: () => context.push('/settings/logs'),
              icon: const Icon(Icons.bug_report_outlined, size: 18),
              label: Text(l.logsTitle),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// "Check for updates" — Android-only (the PWA auto-updates). Re-runs the
/// update check and either offers the update or confirms up-to-date.
class _UpdateTile extends ConsumerStatefulWidget {
  const _UpdateTile();

  @override
  ConsumerState<_UpdateTile> createState() => _UpdateTileState();
}

class _UpdateTileState extends ConsumerState<_UpdateTile> {
  bool _checking = false;

  @override
  Widget build(BuildContext context) {
    if (!ref.read(appUpdateServiceProvider).supportsInAppUpdate) {
      return const SizedBox.shrink();
    }
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        enableBlur: false,
        onTap: _checking ? null : _check,
        child: Row(
          children: [
            const AppIcon(WirdSymbol.download),
            const SizedBox(width: 12),
            Expanded(child: Text(_checking ? l.updateChecking : l.updateCheck)),
            if (_checking)
              const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              const AppIcon(WirdSymbol.chevronRight),
          ],
        ),
      ),
    );
  }

  Future<void> _check() async {
    setState(() => _checking = true);
    final info = await ref.refresh(updateCheckProvider.future);
    if (!mounted) return;
    setState(() => _checking = false);
    if (info != null) {
      await promptAndInstallUpdate(context, ref, info);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).updateUpToDate)),
      );
    }
  }
}

/// UI-language switcher — changes the app's display language on the spot
/// (app.dart watches appLanguageProvider and updates MaterialApp.locale).
class _LanguagePicker extends ConsumerWidget {
  const _LanguagePicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(appLanguageProvider).value ?? 'en';
    return DropdownButton<String>(
      value: current,
      isExpanded: true,
      items: [
        for (final lang in supportedAppLanguages)
          DropdownMenuItem(
            value: lang.code,
            child: Text(
              '${lang.marker}  ${lang.nativeName}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: (code) {
        if (code != null) {
          ref.read(appLanguageProvider.notifier).setLanguage(code);
          _offerQuranTranslation(context, ref, code);
        }
      },
    );
  }
}

class _ThemeModePicker extends ConsumerWidget {
  const _ThemeModePicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider).value ?? AppThemeMode.system;

    return Wrap(
      spacing: 8,
      children: AppThemeMode.values.map((m) {
        final l = AppLocalizations.of(context);
        final label = switch (m) {
          AppThemeMode.system => l.themeSystem,
          AppThemeMode.light => l.themeLight,
          AppThemeMode.dark => l.themeDark,
          AppThemeMode.amoled => l.themeAmoled,
        };
        return ChoiceChip(
          label: Text(label),
          selected: mode == m,
          onSelected: (_) => ref.read(themeModeProvider.notifier).setMode(m),
        );
      }).toList(),
    );
  }
}

/// Curated emerald/gold palette swatches (M22.2). Each chip shows the
/// palette's emerald + gold as a split circle so the choice is visible.
/// Colour theme name in the app language.
String paletteLabel(AppLocalizations l, WirdPalette p) => switch (p.id) {
  'evergreen' => l.paletteEvergreen,
  'classic' => l.paletteClassic,
  'forest' => l.paletteForest,
  'jade' => l.paletteJade,
  'midnight_emerald' => l.paletteMidnightEmerald,
  'sage' => l.paletteSage,
  'teal' => l.paletteTeal,
  'sapphire' => l.paletteSapphire,
  'sand' => l.paletteSand,
  'ruby' => l.paletteRuby,
  'plum' => l.palettePlum,
  _ => p.name,
};

/// Compact colour picker (Wird 2.0): a row of swatches with the chosen
/// theme's name underneath, instead of a long list.
class _PalettePicker extends ConsumerWidget {
  const _PalettePicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(paletteProvider).value ?? defaultPalette;
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final p in wirdPalettes)
              Semantics(
                button: true,
                selected: p.id == current.id,
                label: paletteLabel(l, p),
                excludeSemantics: true,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => ref.read(paletteProvider.notifier).setPalette(p),
                  child: Container(
                    width: 52,
                    height: 52,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: p.id == current.id
                            ? scheme.primary
                            : Colors.transparent,
                        width: 2.5,
                      ),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [p.primary, p.primary, p.accent, p.accent],
                          stops: const [0, 0.62, 0.62, 1],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          paletteLabel(l, current),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _PrayerMethodPicker extends ConsumerWidget {
  const _PrayerMethodPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final override = ref.watch(prayerMethodOverrideProvider).value;

    return DropdownButton<int?>(
      value: override,
      isExpanded: true,
      hint: Text(AppLocalizations.of(context).settingsPrayerMethodAuto),
      items: [
        DropdownMenuItem(
          value: null,
          child: Text(
            AppLocalizations.of(context).settingsPrayerMethodAuto,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        for (final entry in calculationMethodNames.entries)
          DropdownMenuItem(
            value: entry.key,
            child: Text(entry.value, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (v) async {
        await ref.read(prayerMethodOverrideProvider.notifier).setOverride(v);
        try {
          await rescheduleNotifications(ref);
        } catch (_) {
          // Best-effort — see app.dart's _initNotifications for the rationale.
        }
      },
    );
  }
}

class _PrayerSourceIndicator extends ConsumerWidget {
  const _PrayerSourceIndicator();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final previewAsync = ref.watch(prayerTimesPreviewProvider);
    final preview = previewAsync.value;

    if (preview == null) return const SizedBox.shrink();

    final sourceLabel = preview.source == PrayerTimeSource.online
        ? AppLocalizations.of(context).settingsPrayerMethodOnline
        : AppLocalizations.of(context).settingsPrayerMethodOffline;
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        AppLocalizations.of(context).settingsSource(sourceLabel),
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// Today's five times for the chosen city — the same minutes the adhan uses.
class _TodayPrayerTimes extends ConsumerWidget {
  const _TodayPrayerTimes();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(notificationPrefsProvider).value;
    if (prefs?.useManualTimes ?? false) {
      return const SizedBox.shrink();
    }
    final times = ref.watch(todayPrayerTimesProvider).value;
    if (times == null) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final names = {
      Salah.fajr: l.prayerFajr,
      Salah.dhuhr: l.prayerDhuhr,
      Salah.asr: l.prayerAsr,
      Salah.maghrib: l.prayerMaghrib,
      Salah.isha: l.prayerIsha,
    };
    return Padding(
      padding: const EdgeInsets.only(top: WirdSpace.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.prayerTodayTitle, style: theme.textTheme.titleSmall),
          const SizedBox(height: WirdSpace.xs),
          for (final e in names.entries)
            if (times[e.key] case final t?)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Expanded(child: Text(e.value)),
                    Text(
                      TimeOfDay.fromDateTime(t.toLocal()).format(context),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}

class _NotificationsSection extends ConsumerWidget {
  const _NotificationsSection({required this.onChanged});

  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefsAsync = ref.watch(notificationPrefsProvider);
    final prefs = prefsAsync.value ?? const NotificationPrefs();
    final notifier = ref.read(notificationPrefsProvider.notifier);

    Future<void> update(
      NotificationPrefs Function(NotificationPrefs) fn,
    ) async {
      await notifier.updatePrefs(fn);
      onChanged();
    }

    return Column(
      children: [
        SwitchListTile(
          title: Text(AppLocalizations.of(context).settingsDailyReminder),
          subtitle: Text(
            TimeOfDay(
              hour: prefs.dailyReminderHour,
              minute: prefs.dailyReminderMinute,
            ).format(context),
          ),
          value: prefs.dailyReminderEnabled,
          onChanged: (v) => update((p) => p.copyWith(dailyReminderEnabled: v)),
        ),
        ListTile(
          title: Text(AppLocalizations.of(context).settingsReminderTime),
          trailing: const Icon(Icons.access_time_rounded),
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay(
                hour: prefs.dailyReminderHour,
                minute: prefs.dailyReminderMinute,
              ),
            );
            if (picked != null) {
              await update(
                (p) => p.copyWith(
                  dailyReminderHour: picked.hour,
                  dailyReminderMinute: picked.minute,
                ),
              );
            }
          },
        ),
        SwitchListTile(
          title: Text(AppLocalizations.of(context).settingsMorningReminder),
          subtitle: Text(
            AppLocalizations.of(context).settingsMorningReminderDesc,
          ),
          value: prefs.adhkarMorningEnabled,
          onChanged: (v) => update((p) => p.copyWith(adhkarMorningEnabled: v)),
        ),
        SwitchListTile(
          title: Text(AppLocalizations.of(context).settingsEveningReminder),
          subtitle: Text(
            AppLocalizations.of(context).settingsEveningReminderDesc,
          ),
          value: prefs.adhkarEveningEnabled,
          onChanged: (v) => update((p) => p.copyWith(adhkarEveningEnabled: v)),
        ),
        SwitchListTile(
          title: Text(AppLocalizations.of(context).settingsStreakReminder),
          subtitle: Text(
            AppLocalizations.of(context).settingsStreakReminderDesc,
          ),
          value: prefs.streakAtRiskEnabled,
          onChanged: (v) => update((p) => p.copyWith(streakAtRiskEnabled: v)),
        ),
        SwitchListTile(
          title: Text(AppLocalizations.of(context).settingsQuietHours),
          subtitle: Text(
            prefs.quietHoursEnabled
                ? '${_hm(context, prefs.quietStartMinutes)} – ${_hm(context, prefs.quietEndMinutes)}'
                : AppLocalizations.of(context).settingsQuietHoursDesc,
          ),
          value: prefs.quietHoursEnabled,
          onChanged: (v) => update((p) => p.copyWith(quietHoursEnabled: v)),
        ),
        if (prefs.quietHoursEnabled)
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 16,
              end: 16,
              bottom: 8,
            ),
            child: Wrap(
              spacing: 8,
              children: [
                for (final start in [true, false])
                  OutlinedButton.icon(
                    icon: const Icon(Icons.bedtime_outlined, size: 18),
                    label: Text(
                      '${start ? AppLocalizations.of(context).settingsQuietFrom : AppLocalizations.of(context).settingsQuietTo} '
                      '${_hm(context, start ? prefs.quietStartMinutes : prefs.quietEndMinutes)}',
                    ),
                    onPressed: () async {
                      final cur = start
                          ? prefs.quietStartMinutes
                          : prefs.quietEndMinutes;
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay(
                          hour: cur ~/ 60,
                          minute: cur % 60,
                        ),
                      );
                      if (picked == null) return;
                      final m = picked.hour * 60 + picked.minute;
                      await update(
                        (p) => start
                            ? p.copyWith(quietStartMinutes: m)
                            : p.copyWith(quietEndMinutes: m),
                      );
                    },
                  ),
              ],
            ),
          ),
        const Divider(),
        ListTile(
          title: Text(AppLocalizations.of(context).settingsAdhanTone),
          subtitle: Text(
            _toneLabel(AppLocalizations.of(context), prefs.adhanTone),
          ),
          trailing: const Icon(Icons.arrow_drop_down_rounded),
          onTap: () async {
            final picked = await showDialog<AdhanTone>(
              context: context,
              builder: (ctx) => SimpleDialog(
                title: Text(AppLocalizations.of(ctx).settingsChooseAdhanTone),
                children: [
                  for (final tone in AdhanTone.values)
                    SimpleDialogOption(
                      onPressed: () => Navigator.of(ctx).pop(tone),
                      child: Text(
                        _toneLabel(AppLocalizations.of(context), tone),
                      ),
                    ),
                ],
              ),
            );
            if (picked != null) {
              await update((p) => p.copyWith(adhanTone: picked));
            }
          },
        ),
        if (prefs.adhanTone == AdhanTone.adhan)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                icon: const AppIcon(WirdSymbol.play),
                label: Text(AppLocalizations.of(context).settingsPreviewAdhan),
                onPressed: () => _previewAdhan(context),
              ),
            ),
          ),
        if (prefs.adhanTone != AdhanTone.none) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              AppLocalizations.of(context).settingsRemindAdhanFor,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context).prayerFajr),
            dense: true,
            value: prefs.adhanFajr,
            onChanged: (v) => update((p) => p.copyWith(adhanFajr: v)),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context).prayerDhuhr),
            dense: true,
            value: prefs.adhanDhuhr,
            onChanged: (v) => update((p) => p.copyWith(adhanDhuhr: v)),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context).prayerAsr),
            dense: true,
            value: prefs.adhanAsr,
            onChanged: (v) => update((p) => p.copyWith(adhanAsr: v)),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context).prayerMaghrib),
            dense: true,
            value: prefs.adhanMaghrib,
            onChanged: (v) => update((p) => p.copyWith(adhanMaghrib: v)),
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context).prayerIsha),
            dense: true,
            value: prefs.adhanIsha,
            onChanged: (v) => update((p) => p.copyWith(adhanIsha: v)),
          ),
        ],
        const Divider(),
        SwitchListTile(
          title: Text(AppLocalizations.of(context).settingsUseManualTimes),
          value: prefs.useManualTimes,
          onChanged: (v) => update((p) => p.copyWith(useManualTimes: v)),
        ),
        if (prefs.useManualTimes)
          for (final row
              in <
                (
                  String,
                  int,
                  NotificationPrefs Function(NotificationPrefs, int),
                )
              >[
                (
                  AppLocalizations.of(context).prayerFajr,
                  prefs.manualFajrMinutes,
                  (p, m) => p.copyWith(manualFajrMinutes: m),
                ),
                (
                  AppLocalizations.of(context).prayerDhuhr,
                  prefs.manualDhuhrMinutes,
                  (p, m) => p.copyWith(manualDhuhrMinutes: m),
                ),
                (
                  AppLocalizations.of(context).prayerAsr,
                  prefs.manualAsrMinutes,
                  (p, m) => p.copyWith(manualAsrMinutes: m),
                ),
                (
                  AppLocalizations.of(context).prayerMaghrib,
                  prefs.manualMaghribMinutes,
                  (p, m) => p.copyWith(manualMaghribMinutes: m),
                ),
                (
                  AppLocalizations.of(context).prayerIsha,
                  prefs.manualIshaMinutes,
                  (p, m) => p.copyWith(manualIshaMinutes: m),
                ),
              ])
            ListTile(
              dense: true,
              title: Text(row.$1),
              trailing: Text(
                MaterialLocalizations.of(context).formatTimeOfDay(
                  TimeOfDay(hour: row.$2 ~/ 60, minute: row.$2 % 60),
                ),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(
                    hour: row.$2 ~/ 60,
                    minute: row.$2 % 60,
                  ),
                );
                if (picked != null) {
                  await update(
                    (p) => row.$3(p, picked.hour * 60 + picked.minute),
                  );
                }
              },
            ),
      ],
    );
  }
}

/// Hijri date on Today (+ adjustment) and the opt-in crash reports.
class _DateAndPrivacyCard extends ConsumerWidget {
  const _DateAndPrivacyCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final hijri = ref.watch(hijriPrefsProvider).value ?? const HijriPrefs();
    final crash = ref.watch(crashReportsProvider).value ?? false;
    final offsetLabel = hijri.offset > 0
        ? '+${hijri.offset}'
        : '${hijri.offset}';

    return GlassCard(
      enableBlur: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.settingsHijriDate),
            subtitle: Text(
              formatHijri(context, DateTime.now(), offsetDays: hijri.offset),
            ),
            value: hijri.show,
            onChanged: (v) => ref.read(hijriPrefsProvider.notifier).setShow(v),
          ),
          if (hijri.show)
            Row(
              children: [
                Expanded(child: Text(l.settingsHijriAdjust(offsetLabel))),
                IconButton(
                  tooltip: '-1',
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: hijri.offset <= -2
                      ? null
                      : () => ref
                            .read(hijriPrefsProvider.notifier)
                            .setOffset(hijri.offset - 1),
                ),
                IconButton(
                  tooltip: '+1',
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: hijri.offset >= 2
                      ? null
                      : () => ref
                            .read(hijriPrefsProvider.notifier)
                            .setOffset(hijri.offset + 1),
                ),
              ],
            ),
          if (crashReportsAvailable) ...[
            const Divider(),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.settingsCrashReports),
              subtitle: Text(l.settingsCrashReportsDesc),
              value: crash,
              onChanged: (v) => ref.read(crashReportsProvider.notifier).set(v),
            ),
          ],
        ],
      ),
    );
  }
}

String _toneLabel(AppLocalizations l, AdhanTone t) => switch (t) {
  AdhanTone.none => l.toneDefaultSound,
  AdhanTone.adhan => l.toneAdhan,
};

/// Vibration and soft-sound switches (saved; applied app-wide at once).
class _FeedbackToggles extends StatefulWidget {
  const _FeedbackToggles();

  @override
  State<_FeedbackToggles> createState() => _FeedbackTogglesState();
}

class _FeedbackTogglesState extends State<_FeedbackToggles> {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.tune_rounded),
      title: Text(l.lookFeelTitle),
      subtitle: Text(l.lookFeelSubtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push('/settings/look-feel'),
    );
  }
}

/// After a language change, show the Quran translation in the new language
/// (if it's installed) instead of keeping the old language's one; otherwise
/// fall back to the built-in English. Audit 2026-11-27: the English UI kept
/// showing the Urdu translation under an English "Translation:" label.
/// After a language change: use that language's Quran translation if it's
/// already on the device; otherwise ask, and download it on yes.
Future<void> _offerQuranTranslation(
  BuildContext context,
  WidgetRef ref,
  String code,
) async {
  final service = ref.read(translationPackServiceProvider);
  final readerPrefs = ref.read(readerPrefsProvider.notifier);
  final entry = await useQuranTranslationFor(
    service,
    readerPrefs,
    code,
    download: false,
  );
  if (entry == null || await service.isInstalled(entry.id)) return;
  if (!context.mounted) return;
  // The new locale is live by now; build the prompt in it.
  final l = lookupAppLocalizations(Locale(code));
  final name =
      supportedAppLanguages
          .where((x) => x.code == code)
          .firstOrNull
          ?.nativeName ??
      code;
  final yes = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(l.quranPackPromptTitle),
      content: Text(l.quranPackPromptBody(name)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(l.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(l.commonDownload),
        ),
      ],
    ),
  );
  if (yes != true) return;
  if (context.mounted) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l.quranPackDownloading)));
  }
  unawaited(useQuranTranslationFor(service, readerPrefs, code, download: true));
}

String _hm(BuildContext context, int minutes) =>
    TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context);
