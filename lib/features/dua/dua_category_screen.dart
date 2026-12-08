import '../../shared/ui/loading_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../shared/share/share_card.dart';
import '../../core/content/models/dua_models.dart';
import '../../core/l10n/reading_locale.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/app_icon.dart';
import '../../shared/ui/item_actions.dart';
import '../../shared/ui/peek_preview.dart';
import '../settings/plan_edit_controller.dart' show addItemToPlan;
import '../../shared/ui/verse_roundel.dart';
import 'dua_category_titles.dart';
import 'dua_providers.dart';
import '../../shared/ui/arabic_prose_text.dart';

class DuaCategoryScreen extends ConsumerWidget {
  const DuaCategoryScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryAsync = ref.watch(duaCategoryProvider(categoryId));

    return GlassScaffold(
      appBar: GlassAppBar(
        title: Text(
          categoryAsync.value == null
              ? AppLocalizations.of(context).duasTitle
              : duaCategoryTitleFor(context, ref, categoryAsync.value!),
        ),
      ),
      contentPadding: EdgeInsets.zero,
      body: categoryAsync.when(
        loading: () => const LoadingSkeleton(),
        // An unknown category (old or mistyped link) — say so plainly
        // instead of showing the raw error (WQA-020).
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              AppLocalizations.of(context).notFoundBody,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        data: (category) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: category.duas.length,
          itemBuilder: (context, index) => _DuaCard(
            dua: category.duas[index],
            categoryId: categoryId,
            number: index + 1,
          ),
        ),
      ),
    );
  }
}

/// A single dua, using the same collapse/expand + verse-roundel treatment as
/// the hadith cards (user request) so the readers read consistently. Collapsed
/// shows the roundel number + a 3-line Arabic preview; tapping expands to the
/// full Arabic plus — for non-Arabic UI locales — the transliteration and
/// translation, then the reference. When the UI is Arabic those Latin aids are
/// hidden ([showLatinReadingAids]).
class _DuaCard extends ConsumerStatefulWidget {
  const _DuaCard({
    required this.dua,
    required this.number,
    required this.categoryId,
  });

  final Dua dua;
  final String categoryId;
  final int number;

  @override
  ConsumerState<_DuaCard> createState() => _DuaCardState();
}

class _DuaCardState extends ConsumerState<_DuaCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final dua = widget.dua;
    final theme = Theme.of(context);
    final showAids = showLatinReadingAids(Localizations.localeOf(context));
    final l = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final passage = SharePassage(
      arabic: dua.arabic,
      translation: showAids ? dua.translationFor(lang) : '',
      reference: dua.reference,
      route: '/duas/${widget.categoryId}',
    );
    final addToPlan = PeekAction(
      const Icon(Icons.playlist_add_rounded),
      l.itemAddToPlan,
      () async {
        final added = await addItemToPlan(
          ref,
          track: 'dua',
          contentKey: 'd:${dua.id}',
        );
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(added ? l.itemAddedToPlan : l.itemAlreadyInPlan),
          ),
        );
      },
    );
    final actions = [
      PeekAction(const Icon(Icons.copy_rounded), l.commonCopy, () {
        Clipboard.setData(
          ClipboardData(
            text: [
              dua.arabic,
              if (showAids) dua.translationFor(lang),
              dua.reference,
            ].join(_blankLine),
          ),
        );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.itemCopied)));
      }),
      PeekAction(
        const AppIcon(WirdSymbol.share),
        l.commonShare,
        () => showShareSheet(context, passage),
      ),
      addToPlan,
    ];
    final preview = Directionality(
      textDirection: TextDirection.rtl,
      child: ArabicProseText(
        dua.arabic,
        maxLines: 6,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontFamily: 'UthmanicHafs',
          fontFamilyFallback: ['NotoNaskhArabicUI'],
          fontSize: 22,
          height: 1.8,
        ),
      ),
    );

    return ItemActions(
      preview: preview,
      actions: actions,
      swipeEnd: addToPlan,
      swipeKey: ValueKey('dua-swipe-${dua.id}'),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GlassCard(
          enableBlur: false,
          onTap: () => setState(() => _expanded = !_expanded),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  VerseRoundel(number: widget.number, size: 34),
                  const Spacer(),
                  if (dua.repetitions > 1)
                    Chip(label: Text('×${dua.repetitions}')),
                  ShareCardButton(
                    passage: () => SharePassage(
                      arabic: dua.arabic,
                      translation: showAids
                          ? dua.translationFor(
                              Localizations.localeOf(context).languageCode,
                            )
                          : '',
                      reference: dua.reference,
                      route: '/duas/${widget.categoryId}',
                    ),
                  ),
                  ItemActionsButton(preview: preview, actions: actions),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Directionality(
                textDirection: TextDirection.rtl,
                child: ArabicProseText(
                  dua.arabic,
                  maxLines: _expanded ? null : 3,
                  overflow: _expanded
                      ? TextOverflow.clip
                      : TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'UthmanicHafs',
                    fontFamilyFallback: ['NotoNaskhArabicUI'],
                    fontSize: 22,
                    height: 1.8,
                  ),
                ),
              ),
              if (_expanded) ...[
                if (showAids && dua.transliteration != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    dua.transliteration!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                if (showAids) ...[
                  const SizedBox(height: 8),
                  Text(
                    dua.translationFor(
                      Localizations.localeOf(context).languageCode,
                    ),
                  ),
                  // Never switch to English without saying so.
                  if (dua.isEnglishFallback(
                    Localizations.localeOf(context).languageCode,
                  )) ...[
                    const SizedBox(height: 4),
                    Text(
                      AppLocalizations.of(context).hadithShownInEnglish,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
                const SizedBox(height: 8),
                Text(dua.reference, style: theme.textTheme.bodySmall),
                if (dua.source != null) ...[
                  const SizedBox(height: 4),
                  // Most sources are the book's Arabic footnote; the 18 added
                  // on 2026-11-27 are in English, so follow the text's script.
                  Directionality(
                    textDirection: RegExp('[؀-ۿ]').hasMatch(dua.source!)
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    child: Text(dua.source!, style: theme.textTheme.bodySmall),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Two line breaks between copied parts.
const _blankLine = '\n\n';
