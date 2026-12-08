import '../../shared/ui/loading_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/format.dart';
import '../../core/content/models/quran_models.dart';
import '../../shared/glass/glass.dart';
import 'mark_memorized_controller.dart';
import 'quran_providers.dart';
import '../../core/search/arabic_normalizer.dart';
import '../../shared/ui/app_icon.dart';
import '../../shared/ui/state_view.dart';
import '../../shared/ui/peek_preview.dart';

class QuranBrowserScreen extends ConsumerStatefulWidget {
  const QuranBrowserScreen({super.key});

  @override
  ConsumerState<QuranBrowserScreen> createState() => _QuranBrowserScreenState();
}

class _QuranBrowserScreenState extends ConsumerState<QuranBrowserScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final metaAsync = ref.watch(quranMetaProvider);

    return GlassScaffold(
      appBar: GlassAppBar(
        title: Text(AppLocalizations.of(context).quranTitle),
        actions: [
          IconButton(
            icon: const AppIcon(WirdSymbol.check),
            tooltip: AppLocalizations.of(context).quranMarkJuzMemorized,
            onPressed: _markJuzMemorized,
          ),
        ],
      ),
      contentPadding: EdgeInsets.zero,
      body: metaAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (error, stack) => StateView(
          kind: StateKind.error,
          message: AppLocalizations.of(context).commonFailedToLoad('$error'),
        ),
        data: (meta) {
          final filtered = _filterSurahs(meta.surahs, _query);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const AppIcon(WirdSymbol.search),
                    hintText: AppLocalizations.of(context).quranSearchHint,
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final langCode = Localizations.localeOf(
                      context,
                    ).languageCode;
                    final isArabicUi = langCode == 'ar';
                    final surah = filtered[index];
                    final meaning =
                        ref
                            .watch(surahMeaningsProvider)
                            .value?['${surah.number}']?[langCode] ??
                        surah.nameEnglish;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GlassCard(
                        enableBlur: false,
                        onTap: () => context.push('/quran/${surah.number}'),
                        onLongPress: () => showPeekPreview(
                          context,
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                surah.nameArabic,
                                textDirection: TextDirection.rtl,
                                style: const TextStyle(
                                  fontFamily: 'UthmanicHafs',
                                  fontFamilyFallback: ['NotoNaskhArabicUI'],
                                  fontSize: 34,
                                ),
                              ),
                              const SizedBox(height: 8),
                              if (!isArabicUi)
                                Text(
                                  '${surah.number}. ${surah.nameTransliterated} — $meaning',
                                  textAlign: TextAlign.center,
                                  textDirection: TextDirection.ltr,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                              const SizedBox(height: 4),
                              Text(
                                AppLocalizations.of(
                                  context,
                                ).quranAyahsCount(surah.ayahCount),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          actions: [
                            PeekAction(
                              const AppIcon(WirdSymbol.quran),
                              AppLocalizations.of(context).surahOpenInReader,
                              () => context.push(
                                '/read?surah=${surah.number}&ayah=1',
                              ),
                            ),
                            PeekAction(
                              const AppIcon(WirdSymbol.read),
                              AppLocalizations.of(context).commonOpen,
                              () => context.push('/quran/${surah.number}'),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(child: Text('${surah.number}')),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Arabic UI: the Arabic name only, no English.
                                  isArabicUi
                                      ? Text(
                                          surah.nameArabic,
                                          style: const TextStyle(
                                            fontFamily: 'UthmanicHafs',
                                            fontFamilyFallback: [
                                              'NotoNaskhArabicUI',
                                            ],
                                            fontSize: 20,
                                          ),
                                        )
                                      : Text(
                                          '${surah.nameTransliterated} — $meaning',
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                  Text(
                                    // bidiMetaRow (Item B) keeps each part in
                                    // order under RTL instead of scattering
                                    // the numbers ("ayahs · meccan · Juz 1 7").
                                    bidiMetaRow([
                                      AppLocalizations.of(
                                        context,
                                      ).quranAyahsCount(surah.ayahCount),
                                      surah.revelationType == 'meccan'
                                          ? AppLocalizations.of(
                                              context,
                                            ).quranMeccan
                                          : AppLocalizations.of(
                                              context,
                                            ).quranMedinan,
                                      AppLocalizations.of(
                                        context,
                                      ).commonJuzN(surah.startJuz),
                                    ]),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            if (!isArabicUi) ...[
                              const SizedBox(width: 8),
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  surah.nameArabic,
                                  style: const TextStyle(
                                    fontFamily: 'UthmanicHafs',
                                    fontFamilyFallback: ['NotoNaskhArabicUI'],
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _markJuzMemorized() async {
    final l = AppLocalizations.of(context);
    final selected = await showDialog<Set<int>>(
      context: context,
      builder: (_) => const _JuzPickerDialog(),
    );
    if (selected == null || selected.isEmpty || !mounted) return;

    await markQuranMemorized(
      ref,
      selectionType: 'juz',
      selectionIds: selected.toList()..sort(),
      now: DateTime.now(),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l.quranMarkedForRevision)));
  }

  List<SurahMeta> _filterSurahs(List<SurahMeta> surahs, String query) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) return surahs;

    final asNumber = int.tryParse(trimmed);
    return surahs.where((s) {
      if (asNumber != null) return s.number == asNumber;
      return searchMatches(s.nameEnglish, trimmed) ||
          searchMatches(s.nameTransliterated, trimmed) ||
          searchMatches(s.nameArabic, trimmed);
    }).toList();
  }
}

/// Multi-select juz picker for marking whole juz as already memorized (U1).
/// Returns the chosen juz numbers, or null on cancel.
class _JuzPickerDialog extends StatefulWidget {
  const _JuzPickerDialog();

  @override
  State<_JuzPickerDialog> createState() => _JuzPickerDialogState();
}

class _JuzPickerDialogState extends State<_JuzPickerDialog> {
  final _selected = <int>{};

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.quranMarkJuzMemorized),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var n = 1; n <= 30; n++)
                FilterChip(
                  label: Text(l.commonJuzN(n)),
                  selected: _selected.contains(n),
                  onSelected: (v) => setState(
                    () => v ? _selected.add(n) : _selected.remove(n),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.commonCancel),
        ),
        FilledButton(
          onPressed: _selected.isEmpty
              ? null
              : () => Navigator.of(context).pop(_selected),
          child: Text(l.quranMarkMemorizedConfirm),
        ),
      ],
    );
  }
}
