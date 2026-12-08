import 'dart:convert';

import 'package:flutter/material.dart';

import 'item_picker_screen.dart';
import 'track_caps_editor.dart';
import '../../core/learning/track_caps.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/db/database.dart';
import 'plan_edit_controller.dart';

const _dailyMinuteOptions = [5, 10, 15, 20, 30, 45, 60];
const _juzCount = 30;
const _surahCount = 114;

/// Re-plans the Quran portion of an existing plan: selection type/ids,
/// direction, and daily minutes. Diffs by contentKey under the hood
/// ([applyQuranPlanEdit]) so SM-2 progress on surviving items is
/// untouched — only reachable from Settings for plans that include Quran.
class PlanEditScreen extends ConsumerStatefulWidget {
  const PlanEditScreen({super.key});

  @override
  ConsumerState<PlanEditScreen> createState() => _PlanEditScreenState();
}

class _PlanEditScreenState extends ConsumerState<PlanEditScreen> {
  bool _loaded = false;
  bool _saving = false;

  String _selectionType = 'whole';
  List<int> _selectedJuz = [];
  List<int> _selectedSurahs = [];
  String _direction = 'normal';
  int _dailyMinutes = 10;
  bool _wantsHadith = false;
  bool _wantsDuas = false;
  // Exact items chosen in the picker; null = keep the current items.
  List<String>? _hadithKeys;
  List<String>? _duaKeys;
  List<String> _currentHadith = const [];
  List<String> _currentDuas = const [];

  @override
  void initState() {
    super.initState();
    _loadCurrentPlan();
  }

  Future<void> _loadCurrentPlan() async {
    final db = ref.read(appDatabaseProvider);
    final plan = await (db.select(db.userPlans)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (plan == null || !mounted) return;

    final ids = plan.quranSelectionJson == null
        ? const <int>[]
        : (jsonDecode(plan.quranSelectionJson!) as List).cast<int>();

    // Track presence rather than scope so the Dua toggle (not captured by
    // the quran|hadith|both scope enum) reflects reality.
    final items = await db.select(db.srsItems).get();
    final types = items.map((i) => i.contentType).toSet();
    List<String> keysOf(String t) => (items.where((i) => i.contentType == t).toList()
          ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex)))
        .map((i) => i.contentKey)
        .toList();

    if (!mounted) return;
    setState(() {
      _selectionType = plan.quranSelectionType ?? 'whole';
      _selectedJuz = _selectionType == 'juz' ? ids : [];
      _selectedSurahs = _selectionType == 'surahs' ? ids : [];
      _direction = plan.direction;
      _dailyMinutes = plan.dailyMinutes;
      _wantsHadith = types.contains('hadith');
      _wantsDuas = types.contains('dua');
      _currentHadith = keysOf('hadith');
      _currentDuas = keysOf('dua');
      _loaded = true;
    });
  }

  /// Guided curricula (brief v4 §4.1): fill in the choices; the user can
  /// still change anything, and nothing is saved until they tap Save.
  Future<void> _applyCurriculum(String id) async {
    final db = ref.read(appDatabaseProvider);
    setState(() {
      switch (id) {
        case 'juzAmma':
          _selectionType = 'juz'; _selectedJuz = [30]; _wantsHadith = false; _wantsDuas = false; _dailyMinutes = 15;
        case 'short':
          _selectionType = 'surahs'; _selectedSurahs = [1, 103, 108, 110, 112, 113, 114];
          _wantsHadith = false; _wantsDuas = false; _dailyMinutes = 10;
        case 'quranHadith':
          _selectionType = 'juz'; _selectedJuz = [30]; _wantsHadith = true; _wantsDuas = false; _dailyMinutes = 20;
        case 'duas':
          _selectionType = 'surahs'; _selectedSurahs = [1]; _wantsHadith = false; _wantsDuas = true; _dailyMinutes = 10;
        case 'whole':
          _selectionType = 'whole'; _wantsHadith = false; _wantsDuas = false; _dailyMinutes = 30;
      }
    });
    // Per-track amounts that suit each curriculum (user can change them).
    await saveTrackCaps(db, switch (id) {
      'duas' => {'quran': 0, 'hadith': null, 'dua': 3},
      'quranHadith' => {'quran': null, 'hadith': 1, 'dua': null},
      _ => {'quran': null, 'hadith': null, 'dua': null},
    });
    ref.invalidate(trackCapsProvider);
  }

  List<int> get _selectionIds =>
      _selectionType == 'surahs' ? _selectedSurahs : _selectedJuz;

  bool get _hasValidSelection =>
      _selectionType != 'juz' && _selectionType != 'surahs' ||
      _selectionIds.isNotEmpty;

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await applyQuranPlanEdit(
        ref,
        selectionType: _selectionType,
        selectionIds: _selectionIds,
        direction: _direction,
        dailyMinutes: _dailyMinutes,
      );
      // Add/drop the Hadith & Dua tracks and re-interleave (U8). Runs after
      // the Quran edit so it interleaves against the freshly re-planned
      // Quran items.
      await applyContentPlanEdit(
        ref,
        wantsHadith: _wantsHadith,
        wantsDua: _wantsDuas,
        hadithKeys: _hadithKeys,
        duaKeys: _duaKeys,
      );
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).planSaveError('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.planEditTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.curTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(l.curHint, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 6),
                    Wrap(spacing: 8, runSpacing: 4, children: [
                      for (final (id, label) in [
                        ('short', l.curShortSurahs),
                        ('juzAmma', l.curJuzAmma),
                        ('quranHadith', l.curQuranHadith),
                        ('duas', l.curDailyDuas),
                        ('whole', l.curWholeQuran),
                      ])
                        ActionChip(label: Text(label), onPressed: () => _applyCurriculum(id)),
                    ]),
                    const SizedBox(height: 16),
                    Text(l.planSelection, style: const TextStyle(fontWeight: FontWeight.bold)),
                    RadioGroup<String>(
                      groupValue: _selectionType,
                      onChanged: (v) => setState(() => _selectionType = v!),
                      child: Column(
                        children: [
                          RadioListTile<String>(title: Text(l.planWholeQuran), value: 'whole'),
                          RadioListTile<String>(title: Text(l.planSpecificJuz), value: 'juz'),
                          RadioListTile<String>(title: Text(l.planSpecificSurahs), value: 'surahs'),
                        ],
                      ),
                    ),
                    if (_selectionType == 'juz')
                      _MultiPicker(
                        count: _juzCount,
                        label: l.commonJuzWord,
                        selected: _selectedJuz,
                        onChanged: (ids) => setState(() => _selectedJuz = ids),
                      ),
                    if (_selectionType == 'surahs')
                      _MultiPicker(
                        count: _surahCount,
                        label: l.commonSurahWord,
                        selected: _selectedSurahs,
                        onChanged: (ids) => setState(() => _selectedSurahs = ids),
                      ),
                    const SizedBox(height: 16),
                    Text(l.planDirection, style: const TextStyle(fontWeight: FontWeight.bold)),
                    RadioGroup<String>(
                      groupValue: _direction,
                      onChanged: (v) => setState(() => _direction = v!),
                      child: Column(
                        children: [
                          RadioListTile<String>(
                            title: Text(l.planNormalOrder),
                            value: 'normal',
                          ),
                          RadioListTile<String>(
                            title: Text(l.planReversedOrder),
                            value: 'reversed',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(l.planDailyMinutes, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Wrap(
                      spacing: 8,
                      children: _dailyMinuteOptions.map((minutes) {
                        return ChoiceChip(
                          label: Text(l.commonMinutesShort(minutes)),
                          selected: _dailyMinutes == minutes,
                          onSelected: (_) => setState(() => _dailyMinutes = minutes),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l.planIncludeHadith),
                      value: _wantsHadith,
                      onChanged: (v) => setState(() => _wantsHadith = v),
                    ),
                    if (_wantsHadith)
                      _ChooseTile(
                        label: l.planChooseHadith,
                        count: (_hadithKeys ?? _currentHadith).length,
                        onTap: () async {
                          final r = await pickPlanItems(context, track: 'hadith', initial: _hadithKeys ?? _currentHadith);
                          if (r != null) setState(() => _hadithKeys = r);
                        },
                      ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l.planIncludeDuas),
                      value: _wantsDuas,
                      onChanged: (v) => setState(() => _wantsDuas = v),
                    ),
                    if (_wantsDuas)
                      _ChooseTile(
                        label: l.planChooseDuas,
                        count: (_duaKeys ?? _currentDuas).length,
                        onTap: () async {
                          final r = await pickPlanItems(context, track: 'dua', initial: _duaKeys ?? _currentDuas);
                          if (r != null) setState(() => _duaKeys = r);
                        },
                      ),
                    const SizedBox(height: 16),
                    TrackCapsEditor(tracks: [
                      'quran',
                      if (_wantsHadith) 'hadith',
                      if (_wantsDuas) 'dua',
                    ]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: (_hasValidSelection && !_saving) ? _save : null,
                child: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l.planSaveChanges),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MultiPicker extends StatelessWidget {
  const _MultiPicker({
    required this.count,
    required this.label,
    required this.selected,
    required this.onChanged,
  });

  final int count;
  final String label;
  final List<int> selected;
  final ValueChanged<List<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: List.generate(count, (i) => i + 1).map((n) {
        final isSelected = selected.contains(n);
        return FilterChip(
          label: Text('$label $n'),
          selected: isSelected,
          onSelected: (v) {
            final next = [...selected];
            if (v) {
              next.add(n);
            } else {
              next.remove(n);
            }
            onChanged(next);
          },
        );
      }).toList(),
    );
  }
}


class _ChooseTile extends StatelessWidget {
  const _ChooseTile({required this.label, required this.count, required this.onTap});
  final String label;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: 16),
      leading: const Icon(Icons.checklist_rounded),
      title: Text(label),
      subtitle: Text(count == 0 ? l.planChooseAllHint : l.planChosenCount(count)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
