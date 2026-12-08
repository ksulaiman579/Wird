import 'package:flutter/material.dart';

import 'wird_art.dart';

/// Which picture a [StateView] shows (from the asset pack's `ui/states`).
enum StateKind {
  emptyBookmarks('states/empty_bookmarks'),
  emptyDownloads('states/empty_downloads'),
  emptyLibrary('states/empty_library'),
  noResults('states/empty_search'),
  error('states/error_state'),
  offline('states/offline_state'),
  success('states/success_state');

  const StateKind(this.art);
  final String art;
}

/// Shared empty / no-results / error / offline view: artwork, a message,
/// an optional detail line and an optional action. Height follows its
/// content and it scrolls, so long translations and 200% text never clip.
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.kind,
    required this.message,
    this.detail,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final StateKind kind;
  final String message;
  final String? detail;
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Smaller artwork, for use inside lists and cards.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              WirdArt(kind.art, size: compact ? 72 : 128),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: compact
                    ? theme.textTheme.titleSmall
                    : theme.textTheme.titleMedium,
              ),
              if (detail != null) ...[
                const SizedBox(height: 6),
                Text(
                  detail!,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 16),
                FilledButton(onPressed: onAction, child: Text(actionLabel!)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
