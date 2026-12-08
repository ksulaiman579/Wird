import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/content/translation_pack_service.dart';
import '../../core/credits.dart';
import '../../core/db/database.dart';
import '../hadith_reader/hadith_l10n.dart';
import '../../shared/glass/glass.dart';
import '../../shared/ui/ui.dart';

/// Where Wird's content comes from, in plain words: each source grouped by
/// what it provides, with its licence and a link. (Replaces the raw
/// DATA_SOURCES.md dump, which stays in the repo for developers.)
class DataSourcesScreen extends StatelessWidget {
  const DataSourcesScreen({super.key});

  static String _heading(AppLocalizations l, CreditCategory c) => switch (c) {
        CreditCategory.quran => l.navQuran,
        CreditCategory.hadith => l.navHadith,
        CreditCategory.duas => l.exploreSectionDuasAdhkar,
        CreditCategory.recitation => l.dataSourcesRecitation,
        CreditCategory.books => l.knowledgeLibraryTitle,
        CreditCategory.prayer => l.settingsPrayerTimes,
        CreditCategory.design => l.dataSourcesFonts,
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return GlassScaffold(
      appBar: GlassAppBar(title: Text(l.dataSourcesTitle)),
      contentPadding: EdgeInsets.zero,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l.dataSourcesIntro, style: theme.textTheme.bodyMedium),
          const _YourContent(),
          for (final category in CreditCategory.values) ...[
            SectionHeader(_heading(l, category)),
            GlassCard(
              enableBlur: false,
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (final c in credits.where((c) => c.category == category))
                    ListTile(
                      title: Text(c.name),
                      subtitle: c.licence == null ? null : Text(c.licence!),
                      trailing: AppIcon(WirdSymbol.externalLink,
                          size: 18, color: theme.colorScheme.onSurfaceVariant),
                      onTap: () => launchUrl(Uri.parse(c.url),
                          mode: LaunchMode.externalApplication),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}


/// What is on this device: app version, the bundled Quran text, and each
/// downloaded translation or hadith book with its edition and date.
class _YourContent extends ConsumerWidget {
  const _YourContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final db = ref.watch(appDatabaseProvider);
    return FutureBuilder<(String, List<(String, String)>)>(
      future: () async {
        final info = await PackageInfo.fromPlatform();
        final allow = await ref
            .read(translationPackServiceProvider)
            .loadAllowlist()
            .catchError((_) => null as dynamic);
        final packs = await (db.select(db.contentPacks)
              ..where((p) => p.status.equals('downloaded')))
            .get();
        final rows = <(String, String)>[];
        for (final p in packs) {
          final date = p.installedAt == null
              ? ''
              : ' · ${p.installedAt!.toIso8601String().substring(0, 10)}';
          if (p.type == 'translation') {
            String author = p.editionOrCollection;
            try {
              author = (allow.editions as List)
                  .firstWhere((e) => e.id == p.editionOrCollection)
                  .author as String;
            } catch (_) {}
            rows.add((author, '${p.editionOrCollection}$date'));
          } else {
            // ignore: use_build_context_synchronously
            rows.add((hadithCollectionName(context, p.editionOrCollection),
                'hadith-api$date'));
          }
        }
        return ('${info.version} (${info.buildNumber})', rows);
      }(),
      builder: (context, snap) {
        final data = snap.data;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(l.dataSourcesYourContent),
            GlassCard(
              enableBlur: false,
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    title: Text(l.navQuran),
                    subtitle: const Text('Tanzil · Uthmani (KFGQPC Hafs)'),
                  ),
                  if (data != null)
                    for (final (title, sub) in data.$2)
                      ListTile(title: Text(title), subtitle: Text(sub)),
                  if (data != null)
                    ListTile(
                      title: Text(l.dataSourcesAppVersion),
                      subtitle: Text(data.$1),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(l.dataSourcesNoChange, style: theme.textTheme.bodySmall),
          ],
        );
      },
    );
  }
}
