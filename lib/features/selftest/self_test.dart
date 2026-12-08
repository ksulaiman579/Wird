import 'dart:convert';

import 'guided_tests.dart' show loadGuidedResults;
import '../../core/content/tajweed_data.dart';
import '../../core/recitation/recitation_align.dart';
import '../../core/recitation/recitation_model.dart';

import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart'
    show WebViewPlatform;
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/audio/ayah_audio_urls.dart';
import '../../core/cloud/cloud_config.dart';
import '../../core/content/dua_repository.dart';
import '../../core/content/quran_repository.dart';
import '../../core/db/database.dart';
import '../../core/diagnostics/debug_log.dart';
import '../../core/notifications/notification_providers.dart';
import '../../shared/ui/app_icon.dart';
import 'package:flutter/services.dart' show EventChannel;
import '../../core/audio/adhan_player.dart';
import '../../core/gamification/achievements.dart';
import '../../core/i18n/bidi.dart';
import '../../shared/ui/hero_art.dart';
import '../achievements/achievements_screen.dart' show achievementBadgeAsset;
import '../shabab/shabab_catalogue.dart';

class TestResult {
  TestResult(this.name, this.ok, this.detail, this.ms);
  final String name;
  final bool ok;
  final String detail;
  final int ms;
  Map<String, Object> toJson() => {
    'name': name,
    'ok': ok,
    'detail': detail,
    'ms': ms,
  };
}

/// Screens the self-test opens one by one, watching the log for errors.
const _routes = [
  '/read',
  '/quran',
  '/quran/1',
  '/quran/2',
  '/hadith',
  '/hadith/nawawi',
  '/hadith/nawawi/1',
  '/duas',
  '/adhkar/morning',
  '/adhkar/evening',
  '/tasbih',
  '/asma',
  '/qibla',
  '/zakah',
  '/khatmah',
  '/progress',
  '/achievements',
  '/bookmarks',
  '/library',
  '/knowledge',
  '/downloads',
  '/search',
  '/settings',
  '/settings/edit-plan',
  '/settings/about',
  '/settings/data-sources',
  '/almanhaj',
  '/shabab',
];

class SelfTestScreen extends ConsumerStatefulWidget {
  const SelfTestScreen({super.key});
  @override
  ConsumerState<SelfTestScreen> createState() => _SelfTestScreenState();
}

class _SelfTestScreenState extends ConsumerState<SelfTestScreen> {
  final _results = <TestResult>[];
  bool _running = false;
  String _status =
      'Tap Run to test the app. It takes about 2 minutes. '
      'Screens will open and close by themselves.';
  final _note = TextEditingController();

  int _errorLines() => DebugLog.instance.lines
      .where((l) => l.contains('  ERROR  ') || l.contains('  FLUTTER  '))
      .length;

  Future<void> _step(String name, Future<String> Function() body) async {
    final sw = Stopwatch()..start();
    try {
      final d = await body().timeout(const Duration(seconds: 25));
      _results.add(TestResult(name, true, d, sw.elapsedMilliseconds));
    } catch (e) {
      _results.add(TestResult(name, false, '$e', sw.elapsedMilliseconds));
    }
    if (mounted) setState(() {});
  }

  Future<void> _run() async {
    setState(() {
      _running = true;
      _results.clear();
      _status = 'Running…';
    });
    final errorsAtStart = _errorLines();

    await _step('Quran data', () async {
      final repo = ref.read(quranRepositoryProvider);
      final meta = await repo.loadMeta();
      final total = meta.surahs.fold<int>(0, (a, s) => a + s.ayahCount);
      final s2 = await repo.loadSurah(2);
      if (meta.surahs.length != 114 || total != 6236) {
        throw 'surahs ${meta.surahs.length}, ayahs $total';
      }
      return '114 surahs, 6236 ayahs, al-Baqarah ${s2.ayahs.length} ayahs';
    });
    await _step('Duas and adhkar data', () async {
      final repo = ref.read(duaRepositoryProvider);
      final hm = await repo.loadCategories();
      final duas = hm.categories.expand((c) => c.duas).toList();
      final withSource = duas.where((d) => d.source != null).length;
      final adhkar = await repo.loadAdhkar();
      return '${hm.categories.length} chapters, ${duas.length} duas '
          '($withSource with source), adhkar ${adhkar.morning.length}/'
          '${adhkar.evening.length}';
    });
    await _step('Nawawi and 99 Names data', () async {
      final n = jsonDecode(
        await rootBundle.loadString('assets/data/hadith_nawawi.json'),
      );
      final a = jsonDecode(
        await rootBundle.loadString('assets/data/asma_ul_husna.json'),
      );
      final nc = n is List ? n.length : (n as Map).length;
      final ac = a is List ? a.length : (a as Map).length;
      return 'nawawi entries $nc, names $ac';
    });
    await _step('Database', () async {
      final db = ref.read(appDatabaseProvider);
      final rows = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      return '${rows.length} tables, schema v${db.schemaVersion}';
    });
    await _step('All 7 languages load', () async {
      final empty = <String>[];
      for (final loc in AppLocalizations.supportedLocales) {
        final l = lookupAppLocalizations(loc);
        for (final s in [l.navToday, l.commonContinue, l.commonSettings]) {
          if (s.trim().isEmpty) empty.add(loc.toLanguageTag());
        }
      }
      if (empty.isNotEmpty) throw 'empty labels in $empty';
      return AppLocalizations.supportedLocales
          .map((e) => e.toLanguageTag())
          .join(', ');
    });
    await _step('Tajweed data', () async {
      final d = await ref.read(tajweedDataProvider.future);
      final s1 = d.spansFor(1, 1);
      if (d.rules.length != 18 || s1.isEmpty) {
        throw 'rules ${d.rules.length}, 1:1 spans ${s1.length}';
      }
      return '18 rules, 1:1 has ${s1.length} spans, reviewed=${d.reviewed}';
    });
    await _step('Recitation aligner', () async {
      final a = alignRecitation(
        'إِيَّاكَ نَعۡبُدُ وَإِيَّاكَ نَسۡتَعِينُ',
        'اياك نعبد نستعين',
      );
      final om = a.where((w) => w.kind == EventKind.omission).length;
      if (om != 1) throw 'expected 1 omission, got $om';
      return 'omission found; installed model=${await RecitationModel.isInstalled()}';
    });
    await _step('Video player available', () async {
      // Build 10 shipped without the WebView plugin registered, so the
      // Shabab player could not start. Catch that here.
      if (kIsWeb) return 'web (skipped)';
      if (WebViewPlatform.instance == null) {
        throw 'WebView plugin not registered';
      }
      return 'WebView ready';
    });
    await _step('Shabab rights', () async {
      final raw = await rootBundle.loadString(
        'assets/data/shabab_catalogue.json',
      );
      final r =
          (jsonDecode(raw) as Map<String, dynamic>)['rights']
              as Map<String, dynamic>?;
      if (r == null) throw 'no rights record';
      if (r['download'] != false || r['background'] != false) {
        throw 'download/background must be off';
      }
      return 'embed=${r['embed']}, download off, background off';
    });
    await _step('Prayer times', () async {
      final t = await ref.read(prayerTimesPreviewProvider.future);
      return t == null ? 'no city set (skipped)' : 'computed for today';
    });
    await _step('Notifications scheduled', () async {
      if (kIsWeb) return 'web (skipped)';
      final n = await ref.read(notificationServiceProvider).pendingCount();
      return '$n pending';
    });
    await _step('Content mirror reachable', () async {
      if (!CloudConfig.isConfigured) return 'not configured in this build';
      final r = await http.get(
        Uri.parse(
          '${CloudConfig.supabaseUrl}/storage/v1/object/public/content/hadith-packs/eng-bukhari.min.json',
        ),
        headers: {'Range': 'bytes=0-10'},
      );
      if (r.statusCode >= 300) throw 'HTTP ${r.statusCode}';
      return 'HTTP ${r.statusCode}';
    });
    await _step('Recitation audio streams', () async {
      final p = AudioPlayer();
      try {
        final d = await p.setUrl(
          ayahAudioUrl(reciter: defaultReciter, surah: 1, ayah: 1),
        );
        return 'al-Fatihah 1:1 length ${d?.inMilliseconds} ms';
      } finally {
        await p.dispose();
      }
    });

    // Build 7 checks: art, badges, Shabab, RTL counts, adhan, compass.
    await _step('Painted scenes and illustrations', () async {
      var n = 0;
      for (final s in HeroScene.values) {
        await rootBundle.load(s.path);
        n++;
      }
      for (final f in [
        'brain_learning_illustration',
        'quran_rehal_illustration',
        'focus_target_illustration',
        'trophy_milestone_illustration',
      ]) {
        await rootBundle.load(illusPath(f));
        n++;
      }
      return '$n images load';
    });
    await _step('Achievement badges', () async {
      final rules = buildAchievementRules();
      final files = {for (final r in rules) achievementBadgeAsset(r.id)};
      for (final f in files) {
        await rootBundle.load(f);
      }
      return '${rules.length} rules, ${files.length} distinct badges';
    });
    await _step('Shabab Us Sunnah catalogue', () async {
      final raw = await rootBundle.loadString(
        'assets/data/shabab_catalogue.json',
      );
      final en = ShababCatalogue.parse(raw, 'en');
      final bn = ShababCatalogue.parse(raw, 'bn');
      final ar = ShababCatalogue.parse(raw, 'ar');
      final bad = [
        ...en.lessons,
        ...bn.lessons,
      ].where((l) => !RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(l.id));
      if (en.lessons.isEmpty || bn.lessons.isEmpty || ar.lessons.isNotEmpty) {
        throw 'language filter wrong: en ${en.lessons.length}, bn ${bn.lessons.length}, ar ${ar.lessons.length}';
      }
      if (bad.isNotEmpty) throw '${bad.length} bad video IDs';
      return 'en ${en.series.length} series / ${en.lessons.length} lessons, '
          'bn ${bn.series.length} / ${bn.lessons.length}';
    });
    await _step('Counts keep their order in RTL', () async {
      final s = Bidi.isolate('0 / 33');
      if (!s.startsWith(Bidi.fsi) || !s.endsWith(Bidi.pdi)) {
        throw 'not isolated';
      }
      return 'isolated';
    });
    await _step('Adhan player (alarm volume)', () async {
      if (kIsWeb) return 'web (skipped)';
      final p = newAdhanPlayer();
      await p.dispose();
      return 'created with alarm audio';
    });
    await _step('Compass sensor', () async {
      if (kIsWeb || !Platform.isAndroid) return 'not Android (skipped)';
      final first = await const EventChannel(
        'wird/heading',
      ).receiveBroadcastStream().first.timeout(const Duration(seconds: 4));
      return 'heading data: $first';
    });
    await _step('Recitation check model', () async {
      return 'not published yet (skipped)';
    });

    // Open every main screen and watch the log for new errors.
    for (final r in _routes) {
      if (!mounted) break;
      setState(() => _status = 'Opening $r');
      final before = _errorLines();
      final sw = Stopwatch()..start();
      try {
        context.push(r);
        await Future<void>.delayed(const Duration(milliseconds: 1800));
        final added = _errorLines() - before;
        _results.add(
          TestResult(
            'Screen $r',
            added == 0,
            added == 0 ? 'opened' : '$added error line(s) in log',
            sw.elapsedMilliseconds,
          ),
        );
      } catch (e) {
        _results.add(
          TestResult('Screen $r', false, '$e', sw.elapsedMilliseconds),
        );
      }
      if (!mounted) break;
      final router = GoRouter.of(context);
      if (router.canPop()) router.pop();
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
    if (!mounted) return;

    final failed = _results.where((r) => !r.ok).length;
    setState(
      () => _status =
          'Done: ${_results.length - failed} passed, $failed failed. Sending…',
    );
    final sent = await _send(_errorLines() - errorsAtStart);
    if (!mounted) return;
    setState(() {
      _running = false;
      _status =
          'Done: ${_results.length - failed} passed, $failed failed. '
          '${sent ? 'Report sent.' : 'Could not send the report. Check the internet and run again.'}';
    });
  }

  Future<bool> _send(int newErrors) async {
    if (!CloudConfig.isConfigured) return false;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final scale = MediaQuery.of(context).textScaler.scale(1);
    final dark = Theme.of(context).brightness == Brightness.dark;
    try {
      final info = await PackageInfo.fromPlatform();
      final log = DebugLog.instance.lines;
      final body = {
        'app_version': '${info.version}+${info.buildNumber}',
        'platform': kIsWeb ? 'web' : Platform.operatingSystemVersion,
        'locale': locale,
        'text_scale': scale,
        'dark_mode': dark,
        'passed': _results.where((r) => r.ok).length,
        'failed': _results.where((r) => !r.ok).length,
        'new_errors': newErrors,
        'results': [
          for (final r in _results) {...r.toJson(), 'tier': 'automated'},
          for (final e in (await loadGuidedResults()).entries)
            {'name': e.key, 'tier': 'guided', ...e.value},
        ],
        // Run time kept in the note: the report table has no column for it.
        'note': '[run ${DateTime.now().toIso8601String()}] ${_note.text.trim()}'
            .trim(),
        'log': log.skip(log.length > 300 ? log.length - 300 : 0).join('\n'),
      };
      final r = await http.post(
        Uri.parse('${CloudConfig.supabaseUrl}/rest/v1/selftest_reports'),
        headers: {
          'apikey': CloudConfig.supabasePublishableKey,
          'Content-Type': 'application/json',
          'Prefer': 'return=minimal',
        },
        body: jsonEncode(body),
      );
      DebugLog.instance.add('Self-test report upload: HTTP ${r.statusCode}');
      return r.statusCode >= 200 && r.statusCode < 300;
    } catch (e) {
      DebugLog.instance.add('Self-test report upload failed: $e');
      return false;
    }
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Self-test (test version)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(_status, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 12),
          TextField(
            controller: _note,
            enabled: !_running,
            decoration: const InputDecoration(
              labelText: 'Note (optional): what looked wrong?',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _running ? null : _run,
            icon: const AppIcon(WirdSymbol.play),
            label: Text(_running ? 'Running…' : 'Run self-test'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _running ? null : () => context.push('/selftest/guided'),
            child: const Text('Guided tests (need you and the phone)'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _running
                ? null
                : () => context.push('/selftest/recordings'),
            child: const Text('Record recitation test set'),
          ),
          const SizedBox(height: 16),
          for (final r in _results)
            ListTile(
              dense: true,
              leading: AppIcon(
                r.ok ? WirdSymbol.check : WirdSymbol.warning,
                color: r.ok
                    ? theme.colorScheme.primary
                    : theme.colorScheme.error,
              ),
              title: Text(r.name),
              subtitle: Text('${r.detail} · ${r.ms} ms'),
            ),
        ],
      ),
    );
  }
}
