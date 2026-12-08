import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/database.dart';
import '../../core/haptics.dart';
import '../../core/i18n/bidi.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';
import 'tasbih_providers.dart';
import '../../core/audio/ui_sounds.dart';

/// One stage of a multi-stage preset (e.g. SubhanAllah x33, then
/// Alhamdulillah x33, then Allahu Akbar x34).
class _TasbihStage {
  const _TasbihStage(this.label, this.count);
  final String label;
  final int count;
}

/// Arabic wording of each dhikr, copied by tool from the bundled Hisn
/// al-Muslim text (hm-1, hm-2, hm-66, hm-68, hm-91), never typed by hand.
const _stageArabic = <String, String>{
  "SubhanAllah": "سُبْحَانَ اللَّهِ",
  "Alhamdulillah": "الْحَمْدُ للَّهِ",
  "Allahu Akbar": "اللَّهُ أَكبَرُ",
  "Astaghfirullah": "أَسْتَغْفِرُ اللَّهَ",
  "SubhanAllahi wa bihamdihi": "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ",
  "La ilaha illallahu wahdahu la sharika lah…": "لَا إِلَهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ…",
};

class _TasbihPreset {
  const _TasbihPreset(this.label, this.stages, {this.source});
  final String label;
  final List<_TasbihStage> stages;

  /// Where this wording and count are narrated (see
  /// docs/wird2/TASBIH_SOURCES.md). null = a personal target, not a
  /// narrated count, and the picker says so.
  final String? source;

  int get total => stages.fold(0, (sum, s) => sum + s.count);
}

const _classicPreset = _TasbihPreset(
  '33 - 33 - 34 (SubhanAllah, Alhamdulillah, Allahu Akbar)',
  [
    _TasbihStage('SubhanAllah', 33),
    _TasbihStage('Alhamdulillah', 33),
    _TasbihStage('Allahu Akbar', 34),
  ],
  source: 'Sahih Muslim 596',
);

/// The other narrated after-prayer form: 33 + 33 + 33, completing 100 with
/// the tahlil once (Muslim 597; Hisn al-Muslim, after the prayer).
const _afterPrayer100 = _TasbihPreset(
  '33 - 33 - 33 + 1 (SubhanAllah, Alhamdulillah, Allahu Akbar, La ilaha illallahu wahdahu…)',
  [
    _TasbihStage('SubhanAllah', 33),
    _TasbihStage('Alhamdulillah', 33),
    _TasbihStage('Allahu Akbar', 33),
    _TasbihStage('La ilaha illallahu wahdahu la sharika lah…', 1),
  ],
  source: 'Sahih Muslim 597',
);
const _hundredPreset = _TasbihPreset('100', [_TasbihStage('Dhikr', 100)]);

const _subhanAllah33 = _TasbihPreset('SubhanAllah (33)', [
  _TasbihStage('SubhanAllah', 33),
], source: 'Sahih Muslim 596–597');
const _alhamdulillah33 = _TasbihPreset('Alhamdulillah (33)', [
  _TasbihStage('Alhamdulillah', 33),
], source: 'Sahih Muslim 596–597');
const _allahuAkbar33 = _TasbihPreset('Allahu Akbar (33)', [
  _TasbihStage('Allahu Akbar', 33),
], source: 'Sahih Muslim 597');
const _astaghfirullah100 = _TasbihPreset('Astaghfirullah (100)', [
  _TasbihStage('Astaghfirullah', 100),
], source: 'Muslim 4/2076 (Hisn al-Muslim)');
// The narrated 100 is the full tahlil, not the short phrase alone.
const _tahleel100 = _TasbihPreset(
  'La ilaha illallahu wahdahu la sharika lah… (100)',
  [_TasbihStage('La ilaha illallahu wahdahu la sharika lah…', 100)],
  source: 'al-Bukhari 7/67, Muslim 4/2071 (Hisn al-Muslim)',
);
const _subhanAllahiWaBihamdihi100 = _TasbihPreset(
  'SubhanAllahi wa bihamdihi (100)',
  [_TasbihStage('SubhanAllahi wa bihamdihi', 100)],
  source: 'al-Bukhari 7/168, Muslim 4/2071 (Hisn al-Muslim)',
);
const _ninetyNinePreset = _TasbihPreset('99', [_TasbihStage('Dhikr', 99)]);

/// Full-screen tap-anywhere Tasbih counter (M15.3, enhanced in Item 6.9).
class TasbihScreen extends ConsumerStatefulWidget {
  const TasbihScreen({super.key});

  @override
  ConsumerState<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends ConsumerState<TasbihScreen> {
  // Opens straight into the counter (the after-prayer tasbih); the list of
  // presets is one tap away instead of standing in front of the counter.
  _TasbihPreset? _preset = _classicPreset;
  int _stageIndex = 0;
  int _stageCount = 0;
  bool _recorded = false;

  int get _totalCompleted {
    if (_preset == null) return 0;
    final priorStages = _preset!.stages
        .take(_stageIndex)
        .fold<int>(0, (sum, s) => sum + s.count);
    return priorStages + _stageCount;
  }

  void _selectPreset(_TasbihPreset preset) {
    setState(() {
      _preset = preset;
      _stageIndex = 0;
      _stageCount = 0;
      _recorded = false;
    });
  }

  void _selectCustom(String dhikr, int target) {
    final label = dhikr.trim().isEmpty
        ? 'Custom ($target)'
        : '$dhikr ($target)';
    final stageLabel = dhikr.trim().isEmpty ? 'Dhikr' : dhikr.trim();
    _selectPreset(_TasbihPreset(label, [_TasbihStage(stageLabel, target)]));
  }

  void _reset() {
    setState(() {
      _preset = null;
      _stageIndex = 0;
      _stageCount = 0;
      _recorded = false;
    });
  }

  void _onTap() {
    final preset = _preset;
    if (preset == null) return;
    final stage = preset.stages[_stageIndex];
    if (_stageCount >= stage.count) return;

    Haptics.tick();
    UiSounds.tick();
    setState(() {
      _stageCount++;
      if (_stageCount >= stage.count &&
          _stageIndex < preset.stages.length - 1) {
        Haptics.impact();
        _stageIndex++;
        _stageCount = 0;
      }
    });

    if (_totalCompleted >= preset.total && !_recorded) {
      _recorded = true;
      Haptics.success();
      UiSounds.complete();
      recordTasbihSession(
        ref.read(appDatabaseProvider),
        presetLabel: preset.label,
        targetCount: preset.total,
        completedCount: preset.total,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassScaffold(
      appBar: GlassAppBar(
        title: Text(AppLocalizations.of(context).tasbihTitle),
      ),
      body: _preset == null
          ? _PresetPicker(onSelect: _selectPreset, onCustom: _selectCustom)
          : _CounterView(
              preset: _preset!,
              stageIndex: _stageIndex,
              stageCount: _stageCount,
              totalCompleted: _totalCompleted,
              onTap: _onTap,
              onReset: _reset,
            ),
    );
  }
}

class _PresetPicker extends ConsumerWidget {
  const _PresetPicker({required this.onSelect, required this.onCustom});

  final ValueChanged<_TasbihPreset> onSelect;
  final void Function(String dhikr, int target) onCustom;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(tasbihSessionsProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const HeroBanner(scene: HeroScene.tasbih, minHeight: 140),
        const SizedBox(height: 16),
        Text(
          AppLocalizations.of(context).tasbihMultiStage,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        _PresetTile(preset: _classicPreset, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _afterPrayer100, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _hundredPreset, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _ninetyNinePreset, onSelect: onSelect),
        const SizedBox(height: 16),
        Text(
          AppLocalizations.of(context).tasbihIndividualPresets,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        _PresetTile(preset: _subhanAllah33, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _alhamdulillah33, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _allahuAkbar33, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _astaghfirullah100, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _tahleel100, onSelect: onSelect),
        const SizedBox(height: 8),
        _PresetTile(preset: _subhanAllahiWaBihamdihi100, onSelect: onSelect),
        const SizedBox(height: 16),
        const SizedBox(height: 8),
        GlassCard(
          enableBlur: false,
          onTap: () => _showCustomDialog(context, onCustom),
          child: Text(AppLocalizations.of(context).tasbihCustom),
        ),
        const SizedBox(height: 24),
        Text(
          AppLocalizations.of(context).tasbihRecent,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        historyAsync.when(
          loading: () => const LoadingSkeleton(),
          error: (e, st) =>
              Text(AppLocalizations.of(context).commonFailedToLoad('$e')),
          data: (sessions) => sessions.isEmpty
              ? Text(AppLocalizations.of(context).tasbihNoSessions)
              : Column(
                  children: [
                    for (final session in sessions)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: GlassCard(
                          enableBlur: false,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(session.presetLabel),
                              Text('${session.completedCount}'),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  void _showCustomDialog(
    BuildContext context,
    void Function(String dhikr, int target) onCustom,
  ) {
    final nameController = TextEditingController();
    final countController = TextEditingController(text: '100');
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).tasbihCustomTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).tasbihCustomName,
              ),
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: countController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).tasbihCustomTarget,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.of(context).commonCancel),
          ),
          FilledButton(
            onPressed: () {
              final target = int.tryParse(countController.text);
              Navigator.of(context).pop();
              if (target != null && target > 0) {
                onCustom(nameController.text, target);
              }
            },
            child: Text(AppLocalizations.of(context).commonStart),
          ),
        ],
      ),
    );
  }
}

class _CounterView extends StatelessWidget {
  const _CounterView({
    required this.preset,
    required this.stageIndex,
    required this.stageCount,
    required this.totalCompleted,
    required this.onTap,
    required this.onReset,
  });

  final _TasbihPreset preset;
  final int stageIndex;
  final int stageCount;
  final int totalCompleted;
  final VoidCallback onTap;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final stage = preset.stages[stageIndex];
    final finished = totalCompleted >= preset.total;

    // Screen readers: announce the dhikr and the count, and expose the
    // whole area as one button (it was silent before).
    return Semantics(
      button: true,
      enabled: !finished,
      label:
          '${stage.label}. ${AppLocalizations.of(context).a11yTasbihCounter}',
      value: '$totalCompleted / ${preset.total}',
      onTap: finished ? null : onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: finished ? null : onTap,
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (preset.stages.length > 1) ...[
                // Which part of a multi-part tasbih you are on.
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < preset.stages.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: i == stageIndex ? 22 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i <= stageIndex
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
              if (_stageArabic[stage.label] case final arabic?)
                Text(
                  arabic,
                  textDirection: TextDirection.rtl,
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              // Arabic and Urdu readers get the Arabic wording only.
              if (_stageArabic[stage.label] == null ||
                  !const {'ar', 'ur'}.contains(
                    Localizations.localeOf(context).languageCode,
                  ))
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    stage.label == 'Dhikr'
                        ? AppLocalizations.of(context).tasbihGenericDhikr
                        : stage.label,
                    style: _stageArabic[stage.label] == null
                        ? Theme.of(context).textTheme.headlineSmall
                        : Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              const SizedBox(height: 16),
              GlassProgressRing(
                progress: stageCount / stage.count,
                size: 240,
                strokeWidth: 14,
                center: Text(
                  Bidi.isolate('$stageCount / ${stage.count}'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                finished
                    ? AppLocalizations.of(
                        context,
                      ).tasbihComplete(totalCompleted, preset.total)
                    : AppLocalizations.of(context).tasbihTapAnywhere,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: onReset,
                icon: const AppIcon(WirdSymbol.tasbih, size: 18),
                label: Text(AppLocalizations.of(context).tasbihChooseAnother),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PresetTile extends StatelessWidget {
  const _PresetTile({required this.preset, required this.onSelect});

  final _TasbihPreset preset;
  final void Function(_TasbihPreset) onSelect;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return GlassCard(
      enableBlur: false,
      onTap: () => onSelect(preset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(preset.label, style: theme.textTheme.titleSmall),
          ),
          const SizedBox(height: 2),
          Text(
            preset.source != null
                ? l.tasbihSource(preset.source!)
                : l.tasbihPersonalTarget,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
