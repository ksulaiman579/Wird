import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/content/bookmark_service.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';
import '../../core/prefs/app_language_provider.dart';
import 'hadith_providers.dart';
import '../settings/plan_edit_controller.dart' show addItemToPlan;
import '../../core/search/arabic_normalizer.dart';
import '../../shared/ui/state_view.dart';

/// Which subset of the collection the list is showing.
enum _HadithFilter { all, bookmarked }

/// The 40 Hadith of an-Nawawi list (M23.6, render mtcfku): a cream search
/// field, All/Bookmarked filter chips, and one [NumberedContentCard] per
/// hadith (gold ordinal, title, translation teaser, an Arabic line, the
/// source as a reference line, share + bookmark actions). No per-hadith
/// audio exists for this collection, so the card's play button is hidden.
class HadithListScreen extends ConsumerStatefulWidget {
  const HadithListScreen({super.key});

  @override
  ConsumerState<HadithListScreen> createState() => _HadithListScreenState();
}

class _HadithListScreenState extends ConsumerState<HadithListScreen> {
  String _query = '';
  _HadithFilter _filter = _HadithFilter.all;

  String _keyFor(int id) => 'h:nawawi:$id';

  @override
  Widget build(BuildContext context) {
    final hadithsAsync = ref.watch(hadithListProvider);
    final bookmarksAsync = ref.watch(_hadithBookmarksProvider);
    final lang = ref.watch(appLanguageProvider).value ?? 'en';
    final titles = ref.watch(nawawiTitlesProvider).value ?? const {};
    final trs = ref.watch(nawawiTranslationsProvider).value ?? const {};
    final bookmarkedKeys = {
      for (final b in bookmarksAsync.value ?? const []) b.contentKey,
    };

    return GlassScaffold(
      appBar: GlassAppBar(title: Text(AppLocalizations.of(context).hadithNawawiTitle)),
      contentPadding: EdgeInsets.zero,
      body: hadithsAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (error, stack) => StateView(kind: StateKind.error, message: AppLocalizations.of(context).commonFailedToLoad('$error')),
        data: (hadiths) {
          final q = _query.trim().toLowerCase();
          final filtered = hadiths.where((h) {
            if (_filter == _HadithFilter.bookmarked &&
                !bookmarkedKeys.contains(_keyFor(h.id))) {
              return false;
            }
            if (q.isEmpty) return true;
            return searchMatches(titles['${h.id}']?[lang] ?? '', q) ||
                searchMatches(trs['${h.id}']?[lang] ?? '', q) ||
                searchMatches(h.titleEnglish, q) ||
                searchMatches(h.translation, q) ||
                searchMatches(h.arabic, q) ||
                h.id.toString() == q;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const AppIcon(WirdSymbol.search),
                    hintText: AppLocalizations.of(context).hadithListSearch,
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FilterChipRow<_HadithFilter>(
                    options: const [
                      _HadithFilter.all,
                      _HadithFilter.bookmarked,
                    ],
                    selected: _filter,
                    labelOf: (f) =>
                        f == _HadithFilter.all
                            ? AppLocalizations.of(context).commonAll
                            : AppLocalizations.of(context).commonBookmarked,
                    onChanged: (f) => setState(() => _filter = f),
                  ),
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? StateView(kind: StateKind.noResults, message: AppLocalizations.of(context).hadithListNoMatch, compact: true)
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final h = filtered[index];
                          final key = _keyFor(h.id);
                          final l = AppLocalizations.of(context);
                          final title = titles['${h.id}']?[lang] ?? h.titleEnglish;
                          final teaser = trs['${h.id}']?[lang] ?? h.translation;
                          void toggleBookmark() => ref
                              .read(bookmarkServiceProvider)
                              .toggle(contentType: 'hadith', contentKey: key);
                          final bookmarkAction = PeekAction(
                              Icon(bookmarkedKeys.contains(key) ? Icons.bookmark : Icons.bookmark_border),
                              l.commonBookmark,
                              toggleBookmark);
                          final addAction = PeekAction(const Icon(Icons.playlist_add_rounded), l.itemAddToPlan, () async {
                            final added = await addItemToPlan(ref, track: 'hadith', contentKey: key);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(added ? l.itemAddedToPlan : l.itemAlreadyInPlan)));
                          });
                          final actions = [
                            PeekAction(const Icon(Icons.copy_rounded), l.commonCopy, () {
                              Clipboard.setData(ClipboardData(text: [title, h.arabic, teaser, h.source].join('\n\n')));
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.itemCopied)));
                            }),
                            bookmarkAction,
                            addAction,
                          ];
                          final preview = Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('${h.id}. $title', style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 8),
                              Text(teaser, maxLines: 6, overflow: TextOverflow.ellipsis),
                            ],
                          );
                          return ItemActions(
                            preview: preview,
                            actions: actions,
                            swipeStart: bookmarkAction,
                            swipeEnd: addAction,
                            swipeKey: ValueKey('hadith-swipe-${h.id}'),
                            child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: NumberedContentCard(
                              onMore: () => showPeekPreview(context, content: preview, actions: actions),
                              number: h.id,
                              title: titles['${h.id}']?[lang] ?? h.titleEnglish,
                              teaser: trs['${h.id}']?[lang] ?? h.translation,
                              arabic: h.arabic,
                              citations: {h.source: null},
                              bookmarked: bookmarkedKeys.contains(key),
                              onBookmark: () => ref
                                  .read(bookmarkServiceProvider)
                                  .toggle(
                                    contentType: 'hadith',
                                    contentKey: key,
                                  ),
                              onTap: () =>
                                  context.push('/hadith/nawawi/${h.id}'),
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
}

final _hadithBookmarksProvider = StreamProvider((ref) {
  return ref.watch(bookmarkServiceProvider).watchAll('hadith');
});
