import '../../shared/ui/loading_skeleton.dart';
import '../../core/adhkar/count_note.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/adhkar/adhkar_window.dart';
import '../../core/content/models/dua_models.dart';
import '../../core/gamification/achievements.dart' show AchievementRule;
import '../../core/i18n/bidi.dart';
import '../../core/l10n/reading_locale.dart';
import '../../core/notifications/notification_plan.dart';
import '../../core/notifications/notification_providers.dart';
import '../achievements/achievement_l10n.dart';
import '../../shared/glass/glass.dart';
import '../achievements/achievement_providers.dart';
import 'adhkar_providers.dart';
import '../../core/haptics.dart';
import '../../shared/ui/arabic_prose_text.dart';
import '../../shared/ui/app_icon.dart';
import '../../shared/ui/state_view.dart';

class AdhkarReaderScreen extends ConsumerStatefulWidget {
  const AdhkarReaderScreen({super.key, required this.period});

  final String period;

  @override
  ConsumerState<AdhkarReaderScreen> createState() => _AdhkarReaderScreenState();
}

class _AdhkarReaderScreenState extends ConsumerState<AdhkarReaderScreen> {
  final PageController _pageController = PageController();
  List<Dhikr> _items = [];
  List<int> _counts = [];
  bool _celebrated = false;
  bool? _alreadyCompletedToday;

  // Display options (saved): transliteration and translation are toggled
  // independently; Arabic is always shown. null = follow the default for
  // the app language (shown everywhere except the Arabic UI).
  bool? _showTranslit;
  bool? _showTranslation;
  double _arabicSize = 22;

  static const _kTranslit = 'adhkar.showTransliteration';
  static const _kTranslation = 'adhkar.showTranslation';
  static const _kSize = 'adhkar.arabicSize';

  @override
  void initState() {
    super.initState();
    _checkCompletedToday();
    _loadDisplay();
  }

  Future<void> _loadDisplay() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _showTranslit = prefs.getBool(_kTranslit);
      _showTranslation = prefs.getBool(_kTranslation);
      _arabicSize = prefs.getDouble(_kSize) ?? 22;
    });
  }

  Future<void> _saveDisplay() async {
    final prefs = await SharedPreferences.getInstance();
    if (_showTranslit != null) await prefs.setBool(_kTranslit, _showTranslit!);
    if (_showTranslation != null) {
      await prefs.setBool(_kTranslation, _showTranslation!);
    }
    await prefs.setDouble(_kSize, _arabicSize);
  }

  void _openDisplaySheet(bool defaultAids) {
    final l = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          void update(VoidCallback f) {
            setState(f);
            setSheet(() {});
            _saveDisplay();
          }

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    title: Text(l.readerTransliteration),
                    value: _showTranslit ?? defaultAids,
                    onChanged: (v) => update(() => _showTranslit = v),
                  ),
                  SwitchListTile(
                    title: Text(l.readerTranslation),
                    value: _showTranslation ?? defaultAids,
                    onChanged: (v) => update(() => _showTranslation = v),
                  ),
                  ListTile(
                    title: Text(l.readerFontSize),
                    subtitle: Slider(
                      min: 18,
                      max: 40,
                      divisions: 11,
                      value: _arabicSize,
                      label: _arabicSize.round().toString(),
                      onChanged: (v) => update(() => _arabicSize = v),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String get _todayKey => adhkarCompletedKey(
    widget.period,
    adhkarDayFor(widget.period, DateTime.now()),
  );

  Future<void> _checkCompletedToday() async {
    final prefs = await SharedPreferences.getInstance();
    final done = prefs.getBool(_todayKey) ?? false;
    if (mounted) setState(() => _alreadyCompletedToday = done);
  }

  Future<void> _markCompletedToday() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_todayKey, true);
    ref.invalidate(adhkarCompletedTodayProvider(widget.period));
    if (mounted) {
      setState(() => _alreadyCompletedToday = true);
    }
    _clearOngoingNotificationBestEffort();
  }

  /// M14.4: the ongoing adhkar notification for this period doesn't
  /// auto-dismiss (that's the point — it's a "not done yet today"
  /// marker), so completing it here needs to explicitly clear it. Clears
  /// whatever is showing on the channel — the id of the one on screen
  /// depends on which day the plan was built, so cancelling day 0 missed it.
  void _clearOngoingNotificationBestEffort() {
    if (kIsWeb) return;
    final channel = widget.period == 'morning'
        ? NotificationChannel.adhkarMorning
        : NotificationChannel.adhkarEvening;
    ref
        .read(notificationServiceProvider)
        .cancelShown(channel)
        .catchError((_) {});
  }

  /// Takes back the last count (a mis-tap). Not after everything is done.
  void _onUndo(int index) {
    if (_celebrated || _counts[index] <= 0) return;
    Haptics.click();
    setState(() => _counts[index]--);
  }

  void _onTapDhikr(int index) {
    // Guard against malformed data: a dhikr with repetitions <= 0 would make
    // the card un-tappable (0 >= 0) and wedge the flow — no way to advance
    // past it (Item 1.9). Treat it as a single repetition.
    final repetitions = _items[index].repetitions <= 0
        ? 1
        : _items[index].repetitions;
    if (_counts[index] >= repetitions) return;
    setState(() => _counts[index]++);

    final done = _counts[index] >= repetitions;
    // Each tap a light tick; finishing this dhikr a firm double pulse.
    done && repetitions > 1 ? Haptics.target() : Haptics.tick();
    final allDone = List.generate(
      _items.length,
      (i) => _counts[i] >= _items[i].repetitions,
    ).every((d) => d);

    if (allDone && !_celebrated) {
      _celebrated = true;
      _completeAndCelebrate();
    } else if (done && index < _items.length - 1) {
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted && _pageController.hasClients) {
          _pageController.nextPage(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }

  Future<void> _completeAndCelebrate() async {
    await _markCompletedToday();

    // Best-effort: a failure evaluating achievements (e.g. the DB isn't
    // ready for some reason) must never block the completion celebration
    // itself, which is the important part of finishing today's adhkar.
    var newlyUnlocked = const <AchievementRule>[];
    try {
      newlyUnlocked = await evaluateAndUnlockAchievements(ref);
    } catch (_) {
      // Ignored — see above.
    }

    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _showCelebration(newlyUnlocked),
    );
  }

  void _showCelebration(List<AchievementRule> newlyUnlocked) {
    showDialog<void>(
      context: context,
      builder: (context) {
        final l = AppLocalizations.of(context);
        final base = widget.period == 'evening'
            ? l.adhkarCompletedEvening
            : l.adhkarCompletedMorning;
        return AlertDialog(
          title: Text(l.adhkarAllDone),
          content: Text(
            newlyUnlocked.isEmpty
                ? base
                : '$base\n\n'
                      '${l.adhkarAchievementUnlocked(newlyUnlocked.map((r) => achievementTitle(l, r)).join(', '))}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.commonClose),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final setAsync = ref.watch(adhkarSetProvider);
    final title = widget.period == 'evening'
        ? AppLocalizations.of(context).exploreEveningAdhkarTitle
        : AppLocalizations.of(context).exploreMorningAdhkarTitle;

    return GlassScaffold(
      appBar: GlassAppBar(
        title: Text(title),
        actions: [
          IconButton(
            icon: const AppIcon(WirdSymbol.filter),
            tooltip: AppLocalizations.of(context).readerOptions,
            onPressed: () => _openDisplaySheet(
              showLatinReadingAids(Localizations.localeOf(context)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.check_circle_outline_rounded),
            tooltip: AppLocalizations.of(context).adhkarMarkCompleted,
            onPressed: () {
              if (!_celebrated) {
                _celebrated = true;
                _completeAndCelebrate();
              }
            },
          ),
        ],
      ),
      contentPadding: EdgeInsets.zero,
      body: setAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (error, stack) => StateView(
          kind: StateKind.error,
          message: AppLocalizations.of(context).commonFailedToLoad('$error'),
        ),
        data: (set) {
          final items = widget.period == 'evening' ? set.evening : set.morning;
          _items = items;
          if (_counts.length != items.length) {
            _counts = List.filled(items.length, 0);
          }

          if (_alreadyCompletedToday == true && !_celebrated) {
            return _AlreadyDoneView(
              period: widget.period,
              onRedo: () => setState(() => _alreadyCompletedToday = false),
            );
          }

          return PageView.builder(
            controller: _pageController,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final dhikr = items[index];
              return _DhikrCard(
                dhikr: dhikr,
                count: _counts[index],
                index: index,
                total: items.length,
                onTap: () => _onTapDhikr(index),
                onUndo: () => _onUndo(index),
                showTranslit: _showTranslit,
                showTranslation: _showTranslation,
                arabicSize: _arabicSize,
              );
            },
          );
        },
      ),
    );
  }
}

class _AlreadyDoneView extends StatelessWidget {
  const _AlreadyDoneView({required this.period, required this.onRedo});

  final String period;
  final VoidCallback onRedo;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: GlassCard(
          enableBlur: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(WirdSymbol.check, size: 64, color: Colors.green),
              const SizedBox(height: 16),
              Text(
                period == 'evening'
                    ? AppLocalizations.of(context).adhkarCompletedEvening
                    : AppLocalizations.of(context).adhkarCompletedMorning,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              GlassPill(
                enableBlur: false,
                onTap: onRedo,
                child: Text(AppLocalizations.of(context).adhkarReadAgain),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DhikrCard extends StatelessWidget {
  const _DhikrCard({
    required this.dhikr,
    required this.count,
    required this.index,
    required this.total,
    required this.onTap,
    required this.onUndo,
    this.showTranslit,
    this.showTranslation,
    this.arabicSize = 22,
  });

  /// null = default for the app language.
  final bool? showTranslit;
  final bool? showTranslation;
  final double arabicSize;

  final Dhikr dhikr;
  final int count;
  final int index;
  final int total;
  final VoidCallback onTap;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final reps = dhikr.repetitions <= 0 ? 1 : dhikr.repetitions;
    final done = count >= reps;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GlassCard(
        enableBlur: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Bidi.isolateNumbers('${index + 1}/$total'),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            // Arabic (the primary content) leads, then — for non-Arabic UI —
            // the transliteration + translation, all in ONE scroll view so a
            // long item can't squeeze the Arabic out of an Expanded above it.
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: ArabicProseText(
                        withoutCountNotes(dhikr.arabic, reps),
                        style: TextStyle(
                          fontFamily: 'UthmanicHafs',
                          fontFamilyFallback: const ['NotoNaskhArabicUI'],
                          fontSize: arabicSize,
                          height: 1.8,
                        ),
                      ),
                    ),
                    // The transliteration and translation are always Latin
                    // script. In an RTL UI locale (Urdu) they would otherwise
                    // be laid out as RTL paragraphs, which throws the trailing
                    // full stop to the start of the line — so pin them to LTR.
                    if (showTranslit ??
                        showLatinReadingAids(Localizations.localeOf(context)))
                      if (dhikr.transliteration != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              withoutCountNotes(dhikr.transliteration!, reps),
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontStyle: FontStyle.italic),
                            ),
                          ),
                        ),
                    if (showTranslation ??
                        showLatinReadingAids(Localizations.localeOf(context)))
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        // English fallback stays LTR in an RTL UI; a sourced
                        // translation follows the page direction (Urdu = RTL).
                        child: Directionality(
                          textDirection:
                              dhikr.isEnglishFallback(
                                Localizations.localeOf(context).languageCode,
                              )
                              ? TextDirection.ltr
                              : Directionality.of(context),
                          child: Text(
                            withoutCountNotes(
                              dhikr.translationFor(
                                Localizations.localeOf(context).languageCode,
                              ),
                              reps,
                            ),
                          ),
                        ),
                      ),
                    if ((showTranslation ??
                            showLatinReadingAids(
                              Localizations.localeOf(context),
                            )) &&
                        dhikr.isEnglishFallback(
                          Localizations.localeOf(context).languageCode,
                        ))
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          AppLocalizations.of(context).hadithShownInEnglish,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(fontStyle: FontStyle.italic),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Big counter in the middle, undo beside it.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 64),
                Semantics(
                  // Own node (A11Y-1): without this the counter's label merged
                  // with the card text into one card-sized node, so a screen
                  // reader's double-tap landed mid-card and didn't count.
                  container: true,
                  button: true,
                  label: AppLocalizations.of(
                    context,
                  ).adhkarCounterLabel(count, reps),
                  excludeSemantics: true,
                  // A big, filled tap target — the counter is the main
                  // control on this screen, not a footnote.
                  child: Material(
                    color: done
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Theme.of(context).colorScheme.secondaryContainer,
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: onTap,
                      child: GlassProgressRing(
                        progress: count / reps,
                        size: 128,
                        strokeWidth: 8,
                        center: done
                            ? Icon(
                                Icons.check_rounded,
                                size: 36,
                                color: Theme.of(context).colorScheme.primary,
                              )
                            : Text(
                                Bidi.isolateNumbers('$count/$reps'),
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 64,
                  child: count > 0 && !done
                      ? IconButton(
                          tooltip: AppLocalizations.of(context).commonUndo,
                          onPressed: onUndo,
                          icon: const Icon(Icons.undo_rounded),
                        )
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
