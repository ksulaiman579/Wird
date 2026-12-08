import 'package:flutter/material.dart';
import '../../core/i18n/bidi.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/content/library_download_service.dart';
import '../../core/content/library_repository.dart';
import '../../shared/glass/glass.dart';
import 'epub_reader_screen.dart';

/// In-app PDF and EPUB reader for a downloaded Knowledge Library book (M24.6 / Item 1.21).
/// Native-only — on web the library opens the book in a new tab instead, so
/// this screen is never routed to there. Resolves the book (for its title and format)
/// from the catalogue and the on-disk path from the download service; a
/// not-actually-downloaded book (e.g. a stale deep link) shows a short
/// message rather than a blank viewer.
class BookReaderScreen extends ConsumerWidget {
  const BookReaderScreen({super.key, required this.bookId});

  final int bookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(libraryDownloadServiceProvider);
    final bookAsync = ref.watch(_bookProvider(bookId));
    final book = bookAsync.value;
    final title = book?.title ?? AppLocalizations.of(context).bookReaderTitle;

    return GlassScaffold(
      appBar: GlassAppBar(title: Text(title, overflow: TextOverflow.ellipsis)),
      contentPadding: EdgeInsets.zero,
      body: FutureBuilder<String?>(
        future: service.downloadedPath(bookId),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final path = snapshot.data;
          if (path == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  AppLocalizations.of(context).bookNotDownloaded,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          if (book?.format == 'epub' || path.toLowerCase().endsWith('.epub')) {
            return EpubReaderScreen(bookId: bookId, title: title, path: path);
          }
          return _PdfWithPosition(bookId: bookId, path: path);
        },
      ),
    );
  }
}

final _bookProvider = FutureProvider.family((ref, int id) {
  return ref.watch(libraryRepositoryProvider).byId(id);
});

/// PDF view that reopens on the page you last read and shows "page / pages".
class _PdfWithPosition extends StatefulWidget {
  const _PdfWithPosition({required this.bookId, required this.path});

  final int bookId;
  final String path;

  @override
  State<_PdfWithPosition> createState() => _PdfWithPositionState();
}

class _PdfWithPositionState extends State<_PdfWithPosition> {
  int? _startPage;
  int? _page;
  int? _pages;

  String get _key => 'book.lastPage.${widget.bookId}';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _startPage = p.getInt(_key) ?? 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_startPage == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final theme = Theme.of(context);
    return Stack(
      children: [
        PdfViewer.file(
          widget.path,
          initialPageNumber: _startPage!,
          params: PdfViewerParams(
            backgroundColor: theme.colorScheme.surface,
            onViewerReady: (doc, _) {
              if (mounted) setState(() => _pages = doc.pages.length);
            },
            onPageChanged: (n) {
              if (n == null) return;
              setState(() => _page = n);
              SharedPreferences.getInstance().then((p) => p.setInt(_key, n));
            },
          ),
        ),
        if (_page != null && _pages != null)
          PositionedDirectional(
            bottom: 16,
            end: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.inverseSurface.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  Bidi.isolate('$_page / $_pages'),
                  style: theme.textTheme.labelMedium
                      ?.copyWith(color: theme.colorScheme.onInverseSurface),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
