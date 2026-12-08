// Headless screenshots of the whole app: every screen x language x theme, no device.
// Run: flutter test test/shots/shots_test.dart --tags shots   (writes build/shots/*.png)
@Tags(['shots'])
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wird/app.dart';
import 'package:wird/core/db/database.dart';
import 'package:wird/core/prefs/app_language_provider.dart';
import 'package:wird/router.dart';

Future<void> _loadFonts() async {
  final fonts = {
    'UthmanicHafs': ['assets/fonts/UthmanicHafs.otf'],
    'Marcellus': ['assets/fonts/Marcellus-Regular.ttf'],
    'Inter': [
      'assets/fonts/inter/Inter-Regular.ttf',
      'assets/fonts/inter/Inter-Medium.ttf',
      'assets/fonts/inter/Inter-SemiBold.ttf',
      'assets/fonts/inter/Inter-Bold.ttf',
    ],
    'NotoNastaliqUrdu': ['assets/fonts/NotoNastaliqUrdu.ttf'],
    'NotoSansBengali': ['assets/fonts/NotoSansBengali.ttf'],
    'NotoSansDevanagari': ['assets/fonts/NotoSansDevanagari.ttf'],
    'NotoSansMalayalam': ['assets/fonts/NotoSansMalayalam.ttf'],
    'NotoNaskhArabicUI': [
      'assets/fonts/NotoNaskhArabicUI-Regular.ttf',
      'assets/fonts/NotoNaskhArabicUI-Bold.ttf',
    ],
  };
  for (final e in fonts.entries) {
    final l = FontLoader(e.key);
    for (final f in e.value) {
      l.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await l.load();
  }
  // Material icons (the test default draws boxes).
  final icons = FontLoader('MaterialIcons');
  final iconFile = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? 'C:/flutter'}'
    '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (iconFile.existsSync()) {
    icons.addFont(
      Future.value(ByteData.sublistView(iconFile.readAsBytesSync())),
    );
    await icons.load();
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byType(RepaintBoundary).first,
  );
  final image = await tester.runAsync(() => boundary.toImage(pixelRatio: 1.5));
  final bytes = await tester.runAsync(
    () => image!.toByteData(format: ui.ImageByteFormat.png),
  );
  final f = File('build/shots/$name.png')..createSync(recursive: true);
  f.writeAsBytesSync(bytes!.buffer.asUint8List());
}

// --dart-define WAIT=400 lets file-backed screens finish loading (slower run).
const _realWaitMs = int.fromEnvironment('WAIT');

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    // Phone-only plugins: answer with harmless defaults.
    for (final ch in [
      'flutter_timezone',
      'dexterous.com/flutter/local_notifications',
      'dev.fluttercommunity.plus/package_info',
    ]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            MethodChannel(ch),
            (call) async => switch (call.method) {
              'getLocalTimezone' => 'Asia/Bahrain',
              'getAll' => <String, dynamic>{
                'appName': 'Wird',
                'packageName': 'io.github.ksulaiman579.wird',
                'version': '2.0.0',
                'buildNumber': '16',
                'buildSignature': '',
                'installerStore': null,
              },
              _ => null,
            },
          );
    }
    await _loadFonts();
  });

  const theme = String.fromEnvironment('THEME', defaultValue: 'light');
  final scale = double.parse(
    const String.fromEnvironment('SCALE', defaultValue: '1.0'),
  );
  final tag = theme == 'light' && scale == 1.0 ? '' : '${theme}_x$scale';
  for (final lang in const String.fromEnvironment(
    'LANGS',
    defaultValue: 'en,bn',
  ).split(',')) {
    testWidgets('today $lang', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({
        appLanguagePrefsKey: lang,
        'theme_mode': theme,
        'wird_tour_seen': true,
      });
      final db = AppDatabase(NativeDatabase.memory());
      await db
          .into(db.userProfiles)
          .insert(
            UserProfilesCompanion.insert(
              name: 'Test',
              createdAt: DateTime.now(),
            ),
          );
      late ProviderContainer container;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container = ProviderContainer(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
          ),
          child: const RepaintBoundary(child: DailyApp()),
        ),
      );
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final sw = Stopwatch()..start();
      final errors = <String>[];
      final oldOnError = FlutterError.onError;
      for (final route in const String.fromEnvironment(
        'ROUTES',
        defaultValue: '/,/settings,/asma',
      ).split(',')) {
        FlutterError.onError = (d) {
          // Where in the app: the widget creation line (overflows) or the
          // first app frame of the stack (code errors).
          final full = '${d.toString()}\n${d.stack}';
          final where = RegExp(
            r'(?:package:wird/|lib[/\\])[\w/\\]+\.dart:\d+',
          ).allMatches(full).map((m) => m.group(0)).toSet().take(2).join(' | ');
          errors.add(
            '$route: ${d.exceptionAsString().split(String.fromCharCode(10)).first} @ $where',
          );
        };
        try {
          container.read(routerProvider).go(route);
          // Fixed settle time: some screens animate forever.
          for (var i = 0; i < 15; i++) {
            await tester.pump(const Duration(milliseconds: 100));
            // Content screens read asset files; give them real time too.
            if (i % 5 == 4 && _realWaitMs > 0) {
              await tester.runAsync(
                () => Future<void>.delayed(
                  const Duration(milliseconds: _realWaitMs),
                ),
              );
            }
          }
          final t0 = sw.elapsedMilliseconds;
          final name = route == '/'
              ? 'home'
              : route.substring(1).replaceAll(RegExp(r'[^\w-]'), '_');
          await _shot(
            tester,
            tag.isEmpty ? '${lang}_$name' : '$tag/${lang}_$name',
          );
          // ignore: avoid_print
          print('$lang $route shot ${sw.elapsedMilliseconds - t0} ms');
        } catch (e) {
          errors.add('$route: $e');
        }
      }
      FlutterError.onError = oldOnError;
      final errFile = File(
        'build/shots/${tag.isEmpty ? '' : '$tag/'}${lang}_errors.txt',
      )..createSync(recursive: true);
      errFile.writeAsStringSync(errors.toSet().join(String.fromCharCode(10)));
      // ignore: avoid_print
      print('$lang: ${sw.elapsedMilliseconds} ms');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 1));
      // In-memory DB: closing it while screens still hold queries hangs; let it go.
      // Leftover timers/streams from screens are not what this run checks.
      tester.takeException();
    });
  }
}
