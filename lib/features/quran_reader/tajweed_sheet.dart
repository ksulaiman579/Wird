import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/content/tajweed_data.dart';

/// Lists each highlighted part of one ayah with its rule name and a short
/// explanation. The same information as the colours, without needing them.
Future<void> showTajweedSheet(
  BuildContext context,
  String arabic,
  List<TajweedSpan> spans,
  TajweedData data,
) {
  final lang = Localizations.localeOf(context).languageCode;
  final dark = Theme.of(context).brightness == Brightness.dark;
  final items = validSpans(spans, arabic.length);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) {
      final l = AppLocalizations.of(ctx);
      final t = Theme.of(ctx).textTheme;
      return SafeArea(
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          builder: (ctx, controller) => ListView(
            controller: controller,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            children: [
              Text(l.tajweedSheetTitle, style: t.titleLarge),
              const SizedBox(height: 4),
              Text(l.tajweedPendingReview, style: t.bodySmall),
              const SizedBox(height: 12),
              for (final s in items)
                Builder(
                  builder: (_) {
                    final r = data.rules[s.rule]!;
                    final c = dark ? r.darkColor : r.color;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(color: c, width: 2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          arabic.substring(s.start, s.end),
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontFamily: 'UthmanicHafs',
                            fontFamilyFallback: const ['NotoNaskhArabicUI'],
                            fontSize: 24,
                            color: c,
                          ),
                        ),
                      ),
                      title: Text('${r.name} · ${r.arabic}'),
                      subtitle: Text(r.explain(lang)),
                    );
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}
