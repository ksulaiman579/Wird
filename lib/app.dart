import 'core/look_feel.dart';
import 'core/platform/storage_estimate.dart' show requestPersistentStorage;
import 'dart:async' show unawaited;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/script_fonts.dart';
import 'core/backup/backup_service.dart';
import 'core/content/hadith_pack_repository.dart';
import 'core/db/database.dart';
import 'core/notifications/notification_providers.dart';
import 'core/update/background_update_check.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/palette.dart';
import 'core/theme/palette_provider.dart';
import 'l10n/gen/app_localizations.dart';

import 'core/prefs/app_language_provider.dart';
import 'core/theme/theme_mode_provider.dart';
import 'router.dart';

/// Enables mouse/trackpad drag-to-scroll everywhere (Flutter's default
/// [MaterialScrollBehavior] only wires touch), so swipe gestures — e.g.
/// paging between ayahs in the Quran reader — work when the app is driven
/// by a mouse (web/desktop), not just a touchscreen.
class _WirdScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    ...super.dragDevices,
    PointerDeviceKind.mouse,
  };
}

class DailyApp extends ConsumerStatefulWidget {
  const DailyApp({super.key});

  @override
  ConsumerState<DailyApp> createState() => _DailyAppState();
}

class _DailyAppState extends ConsumerState<DailyApp> {
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
      // After the first frame: the timezone database load inside init() is
      // synchronous and used to run before anything was drawn (M27.6).
      if (!kIsWeb) unawaited(_initNotifications());
      if (!kIsWeb) unawaited(_maybeMonthlyBackup());
      // Web (iPhone Safari above all): ask the browser to keep our saved
      // progress instead of clearing it when space runs low.
      if (kIsWeb) unawaited(requestPersistentStorage());
      unawaited(ref.read(hadithPackRepositoryProvider).refreshOutdatedPacks());
    });
  }

  /// Launch-time monthly local backup (Item 1.27b): silent unless it
  /// actually writes one, in which case a brief snackbar notes it.
  Future<void> _maybeMonthlyBackup() async {
    try {
      // Nothing to back up before setup is finished (WQA-012: no "backup
      // saved" message on a fresh install).
      final db = ref.read(appDatabaseProvider);
      if ((await db.select(db.userProfiles).get()).isEmpty) return;
      final service = BackupService(db);
      // The very first backup is written quietly; only later monthly ones
      // get the short note.
      final hadBackup = await service.lastLocalBackupAt() != null;
      final wrote = await service.maybeRunMonthlyBackup();
      if (wrote && hadBackup) {
        _messengerKey.currentState?.showSnackBar(
          SnackBar(
            content: Text(
              lookupAppLocalizations(
                Locale(ref.read(appLanguageProvider).value ?? 'en'),
              ).backupMonthlySaved,
            ),
          ),
        );
      }
    } catch (_) {
      // Best-effort — never disrupt startup.
    }
  }

  Future<void> _initNotifications() async {
    try {
      final service = ref.read(notificationServiceProvider);
      service.onSelectPayload = (payload) {
        ref.read(routerProvider).go(payload);
      };
      await service.init();
      await rescheduleNotifications(ref);
      // Register the ~twice-daily background poll that surfaces an "update
      // available" / announcement notification even when the app is closed
      // (Android only; no backend — it reads the same GitHub JSON).
      await registerBackgroundUpdateCheck();
    } catch (e, st) {
      debugPrint('Notification setup failed: $e $st');
      // Notification setup is best-effort: a missing plugin (e.g. no
      // device/emulator backing flutter_local_notifications) must never
      // crash app startup — this is a real possibility during `flutter
      // test`, which has no platform channel to answer these calls.
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider).value ?? AppThemeMode.system;
    final palette = ref.watch(paletteProvider).value ?? defaultPalette;
    final router = ref.watch(routerProvider);
    final localeCode = ref.watch(appLanguageProvider).value ?? 'en';
    final lookFeel = ref.watch(lookFeelProvider).value ?? const LookFeel();
    ThemeData withLook(ThemeData t) =>
        t.copyWith(pageTransitionsTheme: lookFeel.transitions());

    return MaterialApp.router(
      title: 'Wird',
      scaffoldMessengerKey: _messengerKey,
      debugShowCheckedModeBanner: false,
      scrollBehavior: _WirdScrollBehavior(),
      locale: Locale(localeCode),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: withLook(withScriptFonts(AppTheme.light(palette), localeCode)),
      darkTheme: withLook(
        themeMode == AppThemeMode.amoled
            ? withScriptFonts(AppTheme.amoled(palette), localeCode)
            : withScriptFonts(AppTheme.dark(palette), localeCode),
      ),
      themeMode: AppTheme.flutterThemeMode(themeMode),
      routerConfig: router,
      builder: (context, child) => applyLookFeel(
        context,
        lookFeel,
        _ResponsiveShell(child: child ?? const SizedBox()),
      ),
    );
  }
}

/// Web/desktop parity (M23.12): on wide viewports the app is centred in a
/// ~480dp phone-width column over a parchment backdrop, so the PWA reads
/// like the mobile app instead of stretching edge-to-edge. On phones
/// (narrow viewports) it is a no-op passthrough.
class _ResponsiveShell extends StatelessWidget {
  const _ResponsiveShell({required this.child});

  final Widget child;

  /// Below this the app already fills the screen — no framing.
  static const _breakpoint = 640.0;
  static const _phoneWidth = 480.0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < _breakpoint) return child;

    final scheme = Theme.of(context).colorScheme;
    // A touch darker than the app surface so the phone column reads as a
    // distinct device sitting on a parchment desk.
    final backdrop = Color.alphaBlend(
      scheme.onSurface.withValues(alpha: 0.06),
      scheme.surface,
    );
    return ColoredBox(
      color: backdrop,
      child: Center(
        child: ClipRect(
          child: SizedBox(
            width: _phoneWidth,
            child: Material(color: scheme.surface, elevation: 8, child: child),
          ),
        ),
      ),
    );
  }
}
