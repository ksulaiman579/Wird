import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/gen/app_localizations.dart';
import '../dua/dua_category_titles.dart';
import '../../core/content/models/dua_models.dart';
import '../dua/dua_providers.dart';
import '../hadith/hadith_providers.dart';

/// Lets the user pick exactly which hadith or duas go into their plan
/// (brief v4, Stage 3). Returns the chosen content keys in book order, or
/// null if the user backs out. An empty list means "all, in book order".
Future<List<String>?> pickPlanItems(
  BuildContext context, {
  required String track, // hadith | dua
  required List<String> initial,
}) =>
    Navigator.of(context).push<List<String>>(MaterialPageRoute(
      builder: (_) => ItemPickerScreen(track: track, initial: initial),
    ));

class ItemPickerScreen extends ConsumerStatefulWidget {
  const ItemPickerScreen({super.key, required this.track, required this.initial});
  final String track;
  final List<String> initial;

  @override
  ConsumerState<ItemPickerScreen> createState() => _ItemPickerScreenState();
}

class _Row {
  const _Row(this.key, this.label, {this.header = false});
  final String key;
  final String label;
  final bool header;
}

class _ItemPickerScreenState extends ConsumerState<ItemPickerScreen> {
  late final Set<String> _chosen = {...widget.initial};
  String _query = '';

  List<_Row> _rows(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    if (widget.track == 'hadith') {
      final list = ref.watch(hadithListProvider).value ?? const [];
      final titles = ref.watch(nawawiTitlesProvider).value ?? const {};
      return [
        for (final h in list)
          _Row('h:nawawi:${h.id}', '${h.id}. ${titles['${h.id}']?[lang] ?? h.titleEnglish}'),
      ];
    }
    final hisn = ref.watch(duaCategoriesProvider).value;
    if (hisn == null) return const [];
    final rows = <_Row>[];
    for (final c in hisn.categories) {
      rows.add(_Row(c.id, duaCategoryTitleFor(context, ref, c), header: true));
      var n = 0;
      for (final d in c.duas) {
        n++;
        final tr = d.translationFor(lang);
        final short = tr.length > 70 ? '${tr.substring(0, 70)}…' : tr;
        rows.add(_Row('d:${d.id}', '$n. $short'));
      }
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final all = _rows(context);
    final q = _query.trim().toLowerCase();
    final shown = q.isEmpty
        ? all
        : all.where((r) => !r.header && r.label.toLowerCase().contains(q)).toList();
    final order = {for (var i = 0; i < all.length; i++) all[i].key: i};
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.track == 'hadith' ? l.planChooseHadith : l.planChooseDuas),
        actions: [
          if (_chosen.isNotEmpty)
            TextButton(onPressed: () => setState(_chosen.clear), child: Text(l.planChooseClear)),
          TextButton(
            onPressed: () {
              final out = _chosen.toList()
                ..sort((a, b) => (order[a] ?? 1 << 30).compareTo(order[b] ?? 1 << 30));
              Navigator.of(context).pop(out);
            },
            child: Text(l.planChooseDone),
          ),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: TextField(
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.planChooseSearch),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(_chosen.isEmpty ? l.planChooseAllHint : l.planChosenCount(_chosen.length),
                style: Theme.of(context).textTheme.bodySmall),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: shown.length,
            itemBuilder: (context, i) {
              final r = shown[i];
              if (r.header) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                  child: Text(r.label, style: Theme.of(context).textTheme.titleSmall),
                );
              }
              return CheckboxListTile(
                dense: true,
                value: _chosen.contains(r.key),
                title: Text(r.label),
                onChanged: (v) => setState(() => v == true ? _chosen.add(r.key) : _chosen.remove(r.key)),
              );
            },
          ),
        ),
      ]),
    );
  }
}
