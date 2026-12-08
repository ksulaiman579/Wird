import '../../shared/ui/loading_skeleton.dart';
import 'dart:async' show unawaited;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../quran_reader/quran_language_pack.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/backup/backup_service.dart';
import '../../core/chunking/portion_planner.dart';
import '../../core/content/hadith_pack_repository.dart';
import '../../core/content/translation_pack_service.dart';
import '../../core/db/database.dart';
import '../../core/notifications/notification_prefs.dart';
import '../../core/notifications/notification_providers.dart';
import '../../core/prefs/app_language_provider.dart';
import '../../core/theme/palette_provider.dart';
import '../../core/theme/theme_mode_provider.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/app_icon.dart';
import '../quran_browser/quran_providers.dart';
import '../quran_reader/reader_prefs.dart';
import 'onboarding_controller.dart';
import 'onboarding_state.dart';
import '../../core/search/arabic_normalizer.dart';
import '../../shared/ui/wird_art.dart';

const _juzCount = 30;
const _surahCount = 114;
const _dailyMinutePresets = [5, 10, 15, 20, 30, 45, 60, 90, 120];

String _formatMinutesLabel(AppLocalizations l, int minutes) {
  if (minutes >= 60) {
    final hrs = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) return l.durationHr(hrs);
    return l.durationHrMin(hrs, mins);
  }
  return l.durationMin(minutes);
}

/// Localized mirror of [humanizeDuration] (which stays the English source of
/// truth + unit test) for the onboarding pace estimate. Same buckets, but the
/// units resolve per locale and order correctly under RTL.
String _humanizeDurationLocalized(AppLocalizations l, int days) {
  if (days <= 0) return l.durationLessThanDay;
  if (days < 14) return l.durationDaysValue(days);
  if (days < 60) return l.durationWeeksValue((days / 7).round());
  if (days < 365) {
    final months = (days / 30.44).round();
    return l.durationAboutMonth(months <= 1 ? 1 : months);
  }
  final years = days ~/ 365;
  final remDays = days - years * 365;
  final months = (remDays / 30.44).round();
  final y = l.durationYearsValue(years);
  if (months <= 0) return l.durationAbout(y);
  return l.durationAboutTwo(y, l.durationMonthsValue(months));
}

/// Approximate combined Arabic+English download size per collection —
/// measured directly against the upstream CDN (M13.6), not fetched live
/// at onboarding time (that would mean a network round trip just to show
/// a number). Close enough for a "here's roughly how much this costs"
/// warning; the real transferred size is confirmed once downloaded.
const hadithCollectionSizeMb = <String, double>{
  'bukhari': 13.6,
  'muslim': 11.7,
  'abudawud': 9.7,
  'tirmidhi': 8.7,
  'nasai': 9.3,
  'ibnmajah': 7.2,
  'malik': 3.4,
  // Largest language pack (Hindi); English is 5.3, Malayalam 4.4.
  'hadeethenc': 9.9,
};

/// Onboarding-only, session-scoped — which downloadable Hadith collections
/// the user picked on the final step (M13.6). Not persisted: once
/// onboarding completes and the downloads are kicked off, this selection
/// has done its job (further add/remove happens from the Library screen
/// per M13.7).
class SelectedHadithCollectionsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => <String>{};

  void toggle(String collection) {
    final next = {...state};
    if (!next.add(collection)) next.remove(collection);
    state = next;
  }
}

final selectedHadithCollectionsProvider =
    NotifierProvider<SelectedHadithCollectionsNotifier, Set<String>>(
      SelectedHadithCollectionsNotifier.new,
    );

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _pageIndex = 0;
  bool _completing = false;

  static const _stepCount = 3;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    setState(() => _pageIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _finish() async {
    setState(() => _completing = true);
    // Read the providers now: complete() sends the router to '/', which
    // disposes this screen, and `ref` can't be used after that. Reading it
    // later threw and silently skipped both downloads (audit WQA-025).
    final startLanguagePack = _prepareLanguagePackDownload();
    final startHadith = _prepareHadithCollectionDownloads();
    try {
      await ref.read(onboardingControllerProvider.notifier).complete();
      startLanguagePack();
      startHadith();
      if (mounted) await _rescheduleNotificationsBestEffort();
      if (mounted) context.go('/');
    } catch (e) {
      // M21.3: complete() failing used to leave the user silently stuck on
      // the final step (the juz-overlap data bug aborted its transaction
      // with no visible feedback). Surface it — and still rethrow so the
      // error isn't swallowed from logs/crash reporting.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).obFinishError('$e')),
          ),
        );
      }
      rethrow;
    } finally {
      if (mounted) setState(() => _completing = false);
    }
  }

  /// Best-effort — a notification-scheduling failure (e.g. permission
  /// denied, or no plugin available at all in this test container) must
  /// never block onboarding from completing.
  Future<void> _rescheduleNotificationsBestEffort() async {
    try {
      await rescheduleNotifications(ref);
    } catch (_) {
      // See app.dart's _initNotifications for the same rationale.
    }
  }

  /// Fire-and-forget: if the user picked an additional-language edition
  /// on the final step, kick off its download in the background. Never
  /// awaited — a slow/failed download must not delay finishing onboarding
  /// (the Library screen lets the user retry later either way, per M13.7).
  void Function() _prepareLanguagePackDownload() {
    final lang = ref.read(appLanguageProvider).value ?? 'en';
    if (lang == 'en' || lang == 'ar') return () {};
    // Read everything we need now: this runs after onboarding finishes,
    // when this screen (and its `ref`) is already gone (audit WQA-025).
    final service = ref.read(translationPackServiceProvider);
    final readerPrefs = ref.read(readerPrefsProvider.notifier);
    return () => unawaited(
      useQuranTranslationFor(service, readerPrefs, lang, download: true),
    );
  }

  /// Fire-and-forget, same rationale as the language-pack download: a
  /// slow/failed collection download must never block finishing
  /// onboarding. Runs each selected collection's download concurrently.
  void Function() _prepareHadithCollectionDownloads() {
    final selected = ref.read(selectedHadithCollectionsProvider);
    final repo = ref.read(hadithPackRepositoryProvider);
    return () {
      for (final collection in selected) {
        unawaited(repo.downloadAndInstall(collection).catchError((_) {}));
      }
    };
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingControllerProvider);

    return PopScope(
      canPop: _pageIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _pageIndex > 0 && !_completing) {
          _goTo(_pageIndex - 1);
        }
      },
      child: GlassScaffold(
        contentPadding: EdgeInsets.zero,
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  if (_pageIndex > 0)
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      tooltip: AppLocalizations.of(context).commonBack,
                      onPressed: _completing
                          ? null
                          : () => _goTo(_pageIndex - 1),
                    )
                  else
                    const SizedBox(width: 48),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: (_pageIndex + 1) / _stepCount,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                // Steps only change through Next/Back: a swipe used to skip a
                // step without its checks.
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _pageIndex = i),
                children: [
                  _LanguageStep(onNext: () => _goTo(1)),
                  _WhatStep(state: state, onNext: () => _goTo(2)),
                  _DailyStep(
                    state: state,
                    busy: _completing,
                    onFinish: _finish,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepScaffold extends StatelessWidget {
  const _StepScaffold({
    required this.title,
    required this.children,
    required this.onNext,
    this.nextLabel,
    this.nextEnabled = true,
    this.busy = false,
    this.header,
  });

  /// Optional block above the title (the logo on the first step).
  final Widget? header;
  final String title;
  final List<Widget> children;
  final VoidCallback? onNext;
  final String? nextLabel;
  final bool nextEnabled;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (header != null) Center(child: header!),
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          // Flexible (not Expanded) so a short step's card hugs its content
          // instead of stretching to fill the screen with empty space —
          // long steps (pickers, lists) still get up to the available
          // height and scroll internally as before.
          Flexible(
            child: SingleChildScrollView(
              child: GlassCard(
                enableBlur: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: children,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: (nextEnabled && !busy) ? onNext : null,
              child: busy
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(nextLabel ?? AppLocalizations.of(context).commonNext),
            ),
          ),
          // Item D7: the final step writes the whole plan (6,236 rows on a
          // whole-Quran plan) which can take several seconds — a bare spinner
          // reads as frozen, so name what's happening.
          if (busy) ...[
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context).obPreparingPlan,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _LanguageStep extends ConsumerWidget {
  const _LanguageStep({required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentCode = ref.watch(appLanguageProvider).value ?? 'en';

    final l = AppLocalizations.of(context);
    return _StepScaffold(
      title: l.obLanguageTitle,
      onNext: onNext,
      header: Column(
        children: [
          WirdLogo(size: 72, wordmark: true, tagline: l.brandTagline),
          const SizedBox(height: 16),
          // The offline / no-account promise, shown here instead of a
          // first-launch popup (WQA-012).
          Text(
            l.obDisclaimerBody,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          // Returning users: restore first, skip setup.
          const _RestoreBackupButton(),
          const SizedBox(height: 12),
        ],
      ),
      children: [
        Text(l.obLanguageSubtitle),
        const SizedBox(height: 12),
        ...supportedAppLanguages.map((lang) {
          final isSelected = lang.code == currentCode;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                ref.read(appLanguageProvider.notifier).setLanguage(lang.code);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.outlineVariant,
                    width: isSelected ? 2 : 1,
                  ),
                  color: isSelected
                      ? Theme.of(context).colorScheme.primaryContainer
                      : null,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 34,
                      child: Text(
                        lang.marker,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: kIsWeb ? 15 : 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lang.nativeName,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                          ),
                          Text(
                            lang.englishName,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      Icon(
                        Icons.check_circle,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

/// "Restore from backup" — kept on the first step so a returning user can
/// skip setup entirely.
class _RestoreBackupButton extends ConsumerStatefulWidget {
  const _RestoreBackupButton();

  @override
  ConsumerState<_RestoreBackupButton> createState() =>
      _RestoreBackupButtonState();
}

class _RestoreBackupButtonState extends ConsumerState<_RestoreBackupButton> {
  bool _restoring = false;

  Future<void> _restoreFromBackup() async {
    setState(() => _restoring = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final restored = await BackupService(db).importViaFilePicker();
      if (restored) {
        // Prefs were replaced underneath these — reload them, and re-arm
        // notifications for the restored plan/settings (M26.7).
        ref
          ..invalidate(themeModeProvider)
          ..invalidate(paletteProvider)
          ..invalidate(appLanguageProvider)
          ..invalidate(readerPrefsProvider)
          ..invalidate(notificationPrefsProvider);
        if (!kIsWeb) {
          unawaited(rescheduleNotifications(ref).catchError((_) {}));
        }
      }
      if (restored && mounted) context.go('/');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).obRestoreFailed('$e')),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _restoring = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton.icon(
        onPressed: _restoring ? null : _restoreFromBackup,
        icon: _restoring
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const AppIcon(WirdSymbol.refresh),
        label: Text(AppLocalizations.of(context).obRestoreBackup),
      ),
    );
  }
}

/// Step 2: what to memorise, and (for the Quran) how much — one page.
class _WhatStep extends ConsumerWidget {
  const _WhatStep({required this.state, required this.onNext});

  final OnboardingFormState state;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(onboardingControllerProvider.notifier);
    final l = AppLocalizations.of(context);

    return _StepScaffold(
      header: const Padding(
        padding: EdgeInsets.only(bottom: 12),
        child: WirdArt('memorise/learning_path', size: 96),
      ),
      title: l.obScopeTitle,
      onNext: onNext,
      nextEnabled:
          state.hasValidScope &&
          (!state.wantsQuran || state.hasValidQuranSelection),
      children: [
        CheckboxListTile(
          title: Text(l.quranTitle),
          value: state.wantsQuran,
          onChanged: (v) => controller.updateScope(wantsQuran: v),
        ),
        CheckboxListTile(
          title: Text(l.obScopeHadith),
          value: state.wantsHadith,
          onChanged: (v) => controller.updateScope(wantsHadith: v),
        ),
        CheckboxListTile(
          title: Text(l.obScopeAlsoDuas),
          subtitle: Text(l.obScopeAlsoDuasDesc),
          value: state.wantsDuas,
          onChanged: (v) => controller.updateScope(wantsDuas: v),
        ),
        if (!state.hasValidScope)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l.obScopeChooseOne,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        if (state.wantsQuran) ...[
          const Divider(height: 24),
          Text(
            l.obQuranHowMuch,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          RadioGroup<String>(
            groupValue: state.quranSelectionType,
            onChanged: (v) => controller.updateQuranSelection(selectionType: v),
            child: Column(
              children: [
                RadioListTile<String>(
                  title: Text(l.planWholeQuran),
                  value: 'whole',
                ),
                RadioListTile<String>(
                  title: Text(l.planSpecificJuz),
                  value: 'juz',
                ),
                RadioListTile<String>(
                  title: Text(l.planSpecificSurahs),
                  value: 'surahs',
                ),
              ],
            ),
          ),
          if (state.quranSelectionType == 'juz')
            _JuzPickerTrigger(
              selected: state.selectedJuz,
              onChanged: (ids) =>
                  controller.updateQuranSelection(selectedJuz: ids),
            ),
          if (state.quranSelectionType == 'surahs')
            _SurahPickerTrigger(
              selected: state.selectedSurahs,
              onChanged: (ids) =>
                  controller.updateQuranSelection(selectedSurahs: ids),
            ),
          const SizedBox(height: 12),
          if (state.quranSelectionType != 'surahs')
            Text(
              l.obReversedNote,
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          RadioGroup<String>(
            groupValue: state.direction,
            onChanged: (v) => controller.updateQuranSelection(direction: v),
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
        ],
      ],
    );
  }
}

class _JuzPickerTrigger extends StatelessWidget {
  const _JuzPickerTrigger({required this.selected, required this.onChanged});

  final List<int> selected;
  final ValueChanged<List<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () async {
            final result = await showDialog<List<int>>(
              context: context,
              builder: (context) => _JuzPickerDialog(initialSelected: selected),
            );
            if (result != null) onChanged(result);
          },
          icon: const Icon(Icons.list_alt),
          label: Text(
            selected.isEmpty
                ? AppLocalizations.of(context).obSelectJuz
                : AppLocalizations.of(context).obSelectedJuz(selected.length),
          ),
        ),
        if (selected.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: selected.map((j) {
              return InputChip(
                label: Text(AppLocalizations.of(context).commonJuzN(j)),
                onDeleted: () {
                  final next = [...selected]..remove(j);
                  onChanged(next);
                },
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}

class _JuzPickerDialog extends StatefulWidget {
  const _JuzPickerDialog({required this.initialSelected});

  final List<int> initialSelected;

  @override
  State<_JuzPickerDialog> createState() => _JuzPickerDialogState();
}

class _JuzPickerDialogState extends State<_JuzPickerDialog> {
  late final Set<int> _selected = {...widget.initialSelected};

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 520, maxWidth: 400),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context).obSelectJuzTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      if (_selected.length == _juzCount) {
                        _selected.clear();
                      } else {
                        _selected.addAll(
                          List.generate(_juzCount, (i) => i + 1),
                        );
                      }
                    }),
                    child: Text(
                      _selected.length == _juzCount
                          ? AppLocalizations.of(context).commonClearAll
                          : AppLocalizations.of(context).commonSelectAll,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                itemCount: _juzCount,
                itemBuilder: (context, index) {
                  final juzNumber = index + 1;
                  final isChecked = _selected.contains(juzNumber);
                  return CheckboxListTile(
                    value: isChecked,
                    title: Text(
                      AppLocalizations.of(context).commonJuzN(juzNumber),
                    ),
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          _selected.add(juzNumber);
                        } else {
                          _selected.remove(juzNumber);
                        }
                      });
                    },
                  );
                },
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(AppLocalizations.of(context).commonCancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () =>
                        Navigator.of(context).pop(_selected.toList()..sort()),
                    child: Text(
                      AppLocalizations.of(
                        context,
                      ).obDoneCount(_selected.length),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SurahPickerTrigger extends StatelessWidget {
  const _SurahPickerTrigger({required this.selected, required this.onChanged});

  final List<int> selected;
  final ValueChanged<List<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () async {
            final result = await showDialog<List<int>>(
              context: context,
              builder: (context) =>
                  _SurahPickerDialog(initialSelected: selected),
            );
            if (result != null) onChanged(result);
          },
          icon: const AppIcon(WirdSymbol.quran),
          label: Text(
            selected.isEmpty
                ? AppLocalizations.of(context).obSelectSurahs
                : AppLocalizations.of(
                    context,
                  ).obSelectedSurahs(selected.length),
          ),
        ),
        if (selected.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: selected.map((s) {
              return InputChip(
                label: Text(AppLocalizations.of(context).commonSurahN(s)),
                onDeleted: () {
                  final next = [...selected]..remove(s);
                  onChanged(next);
                },
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}

class _SurahPickerDialog extends ConsumerStatefulWidget {
  const _SurahPickerDialog({required this.initialSelected});

  final List<int> initialSelected;

  @override
  ConsumerState<_SurahPickerDialog> createState() => _SurahPickerDialogState();
}

class _SurahPickerDialogState extends ConsumerState<_SurahPickerDialog> {
  late final Set<int> _selected = {...widget.initialSelected};
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final metaAsync = ref.watch(quranMetaProvider);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 560, maxWidth: 420),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context).obSelectSurahsTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      if (_selected.length == _surahCount) {
                        _selected.clear();
                      } else {
                        _selected.addAll(
                          List.generate(_surahCount, (i) => i + 1),
                        );
                      }
                    }),
                    child: Text(
                      _selected.length == _surahCount
                          ? AppLocalizations.of(context).commonClearAll
                          : AppLocalizations.of(context).commonSelectAll,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: TextField(
                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context).obSearchSurah,
                  prefixIcon: const AppIcon(WirdSymbol.search),
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (val) =>
                    setState(() => _search = val.trim().toLowerCase()),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: metaAsync.when(
                loading: () => const LoadingSkeleton(),
                error: (e, st) => Center(
                  child: Text(AppLocalizations.of(context).obErrorSurahs('$e')),
                ),
                data: (meta) {
                  final filtered = meta.surahs.where((s) {
                    if (_search.isEmpty) return true;
                    return s.number.toString().contains(_search) ||
                        searchMatches(s.nameTransliterated, _search) ||
                        searchMatches(s.nameArabic, _search);
                  }).toList();

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final surah = filtered[index];
                      final isChecked = _selected.contains(surah.number);
                      return CheckboxListTile(
                        value: isChecked,
                        title: Text(
                          '${surah.number}. ${surah.nameTransliterated}',
                        ),
                        subtitle: Text(surah.nameArabic),
                        onChanged: (val) {
                          setState(() {
                            if (val == true) {
                              _selected.add(surah.number);
                            } else {
                              _selected.remove(surah.number);
                            }
                          });
                        },
                      );
                    },
                  );
                },
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(AppLocalizations.of(context).commonCancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () =>
                        Navigator.of(context).pop(_selected.toList()..sort()),
                    child: Text(
                      AppLocalizations.of(
                        context,
                      ).obDoneCount(_selected.length),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Step 3: daily time and the daily reminder, then Finish. Other reminders,
/// the adhan, location and downloads live in Settings / the Library.
class _DailyStep extends ConsumerStatefulWidget {
  const _DailyStep({
    required this.state,
    required this.busy,
    required this.onFinish,
  });

  final OnboardingFormState state;
  final bool busy;
  final VoidCallback onFinish;

  @override
  ConsumerState<_DailyStep> createState() => _DailyStepState();
}

class _DailyStepState extends ConsumerState<_DailyStep> {
  int? _estimatedDays;

  @override
  void initState() {
    super.initState();
    _loadEstimate();
  }

  @override
  void didUpdateWidget(covariant _DailyStep old) {
    super.didUpdateWidget(old);
    // The selection can change on step 2 after this page was built.
    if (old.state.quranSelectionType != widget.state.quranSelectionType ||
        old.state.selectedJuz != widget.state.selectedJuz ||
        old.state.selectedSurahs != widget.state.selectedSurahs ||
        old.state.wantsQuran != widget.state.wantsQuran) {
      _loadEstimate();
    }
  }

  Future<void> _loadEstimate() async {
    if (!widget.state.wantsQuran) {
      if (_estimatedDays != null) setState(() => _estimatedDays = null);
      return;
    }
    final controller = ref.read(onboardingControllerProvider.notifier);
    final totalWords = await controller.quranWordCountForSelection();
    if (mounted) {
      setState(() {
        _estimatedDays = estimateDaysToComplete(
          totalWords,
          ref.read(onboardingControllerProvider).dailyMinutes,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(onboardingControllerProvider.notifier);
    final l = AppLocalizations.of(context);
    final prefs =
        ref.watch(notificationPrefsProvider).value ?? const NotificationPrefs();

    return _StepScaffold(
      header: const Padding(
        padding: EdgeInsets.only(bottom: 12),
        child: WirdArt('memorise/focus_target', size: 96),
      ),
      title: l.obTimeTitle,
      onNext: widget.onFinish,
      nextLabel: l.commonFinish,
      busy: widget.busy,
      children: [
        Center(
          child: Text(
            _formatMinutesLabel(l, widget.state.dailyMinutes),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Slider(
          value: widget.state.dailyMinutes.clamp(5, 120).toDouble(),
          min: 5,
          max: 120,
          divisions: 23,
          label: _formatMinutesLabel(l, widget.state.dailyMinutes),
          onChanged: (val) {
            controller.updateDailyMinutes(val.round());
            _loadEstimate();
          },
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _dailyMinutePresets.map((minutes) {
            return ChoiceChip(
              label: Text(_formatMinutesLabel(l, minutes)),
              selected: widget.state.dailyMinutes == minutes,
              onSelected: (_) {
                controller.updateDailyMinutes(minutes);
                _loadEstimate();
              },
            );
          }).toList(),
        ),
        if (_estimatedDays != null) ...[
          const SizedBox(height: 16),
          Text(
            l.obPaceEstimate(_humanizeDurationLocalized(l, _estimatedDays!)),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
        if (!kIsWeb) ...[
          const Divider(height: 24),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.settingsDailyReminder),
            value: prefs.dailyReminderEnabled,
            onChanged: (v) => ref
                .read(notificationPrefsProvider.notifier)
                .updatePrefs((p) => p.copyWith(dailyReminderEnabled: v)),
          ),
          if (prefs.dailyReminderEnabled)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.settingsReminderTime),
              trailing: Text(
                TimeOfDay(
                  hour: prefs.dailyReminderHour,
                  minute: prefs.dailyReminderMinute,
                ).format(context),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(
                    hour: prefs.dailyReminderHour,
                    minute: prefs.dailyReminderMinute,
                  ),
                );
                if (picked != null) {
                  await ref
                      .read(notificationPrefsProvider.notifier)
                      .updatePrefs(
                        (p) => p.copyWith(
                          dailyReminderHour: picked.hour,
                          dailyReminderMinute: picked.minute,
                        ),
                      );
                }
              },
            ),
        ],
      ],
    );
  }
}
