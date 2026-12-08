import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/db/database.dart';
import '../../core/learning/track_caps.dart';

/// New items per day, set separately for Quran, Hadith and Duas. Saves at
/// once; never touches learning history.
class TrackCapsEditor extends ConsumerWidget {
  const TrackCapsEditor({super.key, required this.tracks});

  /// Tracks to show (only those in the user's plan).
  final List<String> tracks;

  static const _choices = <int?>[null, 0, 1, 2, 3, 5, 10];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final caps = ref.watch(trackCapsProvider).value ?? const <String, int>{};
    String name(String tr) => switch (tr) {
          'quran' => l.navQuran,
          'hadith' => l.navHadith,
          _ => l.navDuas,
        };
    String label(int? v) => v == null ? l.planCapAuto : v == 0 ? l.planCapPaused : '$v';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.planNewPerDay, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(l.planNewPerDayHint, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        for (final tr in tracks)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(children: [
              SizedBox(width: 72, child: Text(name(tr))),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: [
                    for (final v in _choices)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 6),
                        child: ChoiceChip(
                          label: Text(label(v)),
                          selected: caps[tr] == v,
                          onSelected: (_) async {
                            await saveTrackCaps(ref.read(appDatabaseProvider), {tr: v});
                            ref.invalidate(trackCapsProvider);
                          },
                        ),
                      ),
                  ]),
                ),
              ),
            ]),
          ),
      ],
    );
  }
}
