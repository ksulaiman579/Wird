import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Guided tests (TEST BUILD ONLY): checks that need a person and a real
/// phone. Each step says what to do and what should happen; the tester
/// records Pass / Fail / Skip / Can't tell, with an optional note. Results
/// are kept on the phone and sent with the self-test report, labelled
/// "guided" so they are never mixed with automated results.
class GuidedStep {
  const GuidedStep(this.id, this.area, this.todo, this.expect, [this.route]);
  final String id;
  final String area;
  final String todo;
  final String expect;
  final String? route;
}

const guidedSteps = <GuidedStep>[
  GuidedStep('G01', 'Recitation', 'Memorise > start a session on a Quran item you know. At "Test yourself" tap "Check my recitation". Recite the ayahs correctly, then stop and wait.',
      'Listening starts by itself. Words appear as you recite. About 2.5 s after you stop it finishes on its own and most words show as recited.', '/session'),
  GuidedStep('G02', 'Recitation', 'Try again, and leave out one word in the middle on purpose.',
      'That word is struck through as "Not heard". Others are fine.'),
  GuidedStep('G03', 'Recitation', 'Try again and say one word twice.',
      'The repeat shows as "Extra or repeated" (small, grey). It is not counted as a mistake in the score.'),
  GuidedStep('G04', 'Recitation', 'Try again, pause for about 2 seconds in the middle (like a breath), then carry on.',
      'It keeps listening through the pause and shows "Take your time".'),
  GuidedStep('G05', 'Recitation', 'Try again and stay silent.',
      'After about 12 s: "Didn\'t hear any recitation".'),
  GuidedStep('G06', 'Recitation', 'Start reciting, then lock the screen. Unlock.',
      'The microphone stopped (no mic icon in the status bar). The sheet shows a result or an error, not "Listening".'),
  GuidedStep('G07', 'Recitation', 'Android Settings > Apps > Wird > Permissions: deny the microphone. Open the recitation check.',
      'A clear message that Wird needs the microphone, and Try again. Allow it again afterwards.'),
  GuidedStep('G08', 'Recitation', 'Try it with background noise (TV or fan on).',
      'Note what happens. It should not mark many correct words wrong.'),
  GuidedStep('G09', 'Tajweed', 'Quran reader > options > turn Tajweed on. Open Al-Fatihah and Al-Ikhlas.',
      'Letters are coloured by rule. Tap an ayah: a list of the highlighted parts with rule names opens.', '/read?surah=1'),
  GuidedStep('G10', 'Tajweed', 'Same, in dark theme and AMOLED.',
      'Colours are readable on the dark background.'),
  GuidedStep('G11', 'Shabab', 'Explore > Shabab Us Sunnah (English or Bengali app). Play a lesson.',
      'It plays inside Wird (not the YouTube app). Controls and full screen work.', '/shabab'),
  GuidedStep('G12', 'Shabab', 'Watch a minute, go back, open the same lesson again.',
      'It continues from where you stopped. The hub shows it under "Continue watching".'),
  GuidedStep('G13', 'Shabab', 'Tap Save, and write a note with the clock button.',
      'It appears under "Saved"; the note keeps the time stamp after leaving and coming back.'),
  GuidedStep('G14', 'Themes', 'Settings > Theme: Dark, then AMOLED. Walk Today, Read, the Quran reader and a dua.',
      'Nothing unreadable, no white flashes, gold/green look intentional.', '/settings'),
  GuidedStep('G15', 'Text size', 'Android Settings > Display > Font size: largest. Walk Today, the session, the Quran reader, Settings, in English and Arabic.',
      'No overlapping or cut-off text; buttons still usable.'),
  GuidedStep('G16', 'Languages', 'Switch the app to each language you can read. Glance at Today, Read and Settings.',
      'No English left where a translation should be (except dua translations not yet sourced).', '/settings'),
  GuidedStep('G17', 'Plan', 'Settings > memorisation plan: set new items per day, e.g. Quran 1, Duas 3. Go to Today.',
      'Today\'s new count follows those numbers. A "Why this plan" line explains the plan.', '/settings/edit-plan'),
  GuidedStep('G18', 'Progress', 'More > Progress.',
      '"By track" shows Quran, Hadith and Duas separately.', '/progress'),
  GuidedStep('G19', 'Backup', 'Settings > Backup: export a backup. Then restore it.',
      'Restore succeeds; progress, bookmarks and plan are unchanged.', '/settings'),
  GuidedStep('G20', 'Update', 'Install the next test APK over this one (do not uninstall).',
      'Installs over it; progress and settings are still there.'),
  GuidedStep('G21', 'Qibla', 'Tools > Qibla, outdoors or away from metal, with location on.',
      'Points the right way (compare with a known direction).', '/qibla'),
  GuidedStep('G22', 'Adhan', 'Turn on the adhan for the next prayer and wait for it (or set a test time if offered).',
      'The adhan sounds on time, even with the screen off.'),
];

enum GuidedOutcome { pass, fail, skip, cantTell }

const _key = 'guided_test_results';

Future<Map<String, Map<String, String>>> loadGuidedResults() async {
  try {
    final raw = (await SharedPreferences.getInstance()).getString(_key);
    if (raw == null) return {};
    return (jsonDecode(raw) as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, (v as Map<String, dynamic>).cast<String, String>()));
  } catch (_) {
    return {};
  }
}

Future<void> _saveGuided(Map<String, Map<String, String>> r) async {
  try {
    (await SharedPreferences.getInstance()).setString(_key, jsonEncode(r));
  } catch (_) {}
}

class GuidedTestsScreen extends StatefulWidget {
  const GuidedTestsScreen({super.key});

  @override
  State<GuidedTestsScreen> createState() => _GuidedTestsScreenState();
}

class _GuidedTestsScreenState extends State<GuidedTestsScreen> {
  Map<String, Map<String, String>> _r = {};
  int _i = 0;
  final _note = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadGuidedResults().then((r) {
      if (!mounted) return;
      setState(() {
        _r = r;
        _i = guidedSteps.indexWhere((s) => !r.containsKey(s.id));
        if (_i < 0) _i = 0;
        _note.text = _r[guidedSteps[_i].id]?['note'] ?? '';
      });
    });
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _record(GuidedOutcome o) {
    final s = guidedSteps[_i];
    setState(() {
      _r[s.id] = {
        'outcome': o.name,
        'note': _note.text.trim(),
        'at': DateTime.now().toIso8601String(),
      };
      if (_i < guidedSteps.length - 1) _i++;
      _note.text = _r[guidedSteps[_i].id]?['note'] ?? '';
    });
    _saveGuided(_r);
  }

  @override
  Widget build(BuildContext context) {
    final s = guidedSteps[_i];
    final t = Theme.of(context).textTheme;
    final done = _r.length;
    return Scaffold(
      appBar: AppBar(title: Text('Guided tests ($done/${guidedSteps.length})')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LinearProgressIndicator(value: done / guidedSteps.length),
          const SizedBox(height: 16),
          Text('${s.id} · ${s.area}', style: t.labelLarge),
          const SizedBox(height: 8),
          Text('Do this', style: t.titleSmall),
          Text(s.todo, style: t.bodyLarge),
          const SizedBox(height: 12),
          Text('It should', style: t.titleSmall),
          Text(s.expect, style: t.bodyLarge),
          if (s.route != null) ...[
            const SizedBox(height: 8),
            OutlinedButton(onPressed: () => context.push(s.route!), child: const Text('Open that screen')),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _note,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Note (what you saw)', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            FilledButton(onPressed: () => _record(GuidedOutcome.pass), child: const Text('Pass')),
            FilledButton.tonal(onPressed: () => _record(GuidedOutcome.fail), child: const Text('Fail')),
            OutlinedButton(onPressed: () => _record(GuidedOutcome.cantTell), child: const Text("Can't tell")),
            TextButton(onPressed: () => _record(GuidedOutcome.skip), child: const Text('Skip')),
          ]),
          const Divider(height: 32),
          for (var k = 0; k < guidedSteps.length; k++)
            ListTile(
              dense: true,
              selected: k == _i,
              title: Text('${guidedSteps[k].id} ${guidedSteps[k].area}'),
              trailing: Text(_r[guidedSteps[k].id]?['outcome'] ?? '—'),
              onTap: () => setState(() {
                _i = k;
                _note.text = _r[guidedSteps[k].id]?['note'] ?? '';
              }),
            ),
        ],
      ),
    );
  }
}
