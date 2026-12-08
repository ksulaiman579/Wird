import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/content/models/translation_pack_models.dart';
import '../../core/content/translation_pack_service.dart';
import 'reader_prefs.dart';

/// App language -> the allowlist's language code, where they differ.
const _iso3 = {'hi': 'hin', 'ml': 'mal', 'ur': 'urd', 'bn': 'ben', 'ar': 'ara'};

/// The verified Quran translation for app language [lang], if there is one.
/// English is bundled and Arabic needs none, so both return null.
TranslationEditionEntry? editionForLanguage(
  TranslationAllowlist allowlist,
  String lang,
) {
  if (lang == 'en' || lang == 'ar') return null;
  return allowlist.editions
      .where((e) => e.languageCode == lang || e.languageCode == _iso3[lang])
      .firstOrNull;
}

/// One ayah in the reader's chosen translation, or null when none is
/// chosen or the pack isn't installed yet (callers show the bundled English).
final ayahTranslationProvider = FutureProvider.autoDispose
    .family<String?, (int surah, int ayah)>((ref, key) async {
      final prefs = await ref.watch(readerPrefsProvider.future);
      final id = prefs.showExtraTranslation ? prefs.extraEditionId : null;
      if (id == null) return null;
      // Re-run when the pack finishes downloading.
      ref.watch(_packStatusProvider(id));
      final t = await ref
          .watch(translationPackServiceProvider)
          .extraTranslationFor(editionId: id, surah: key.$1, ayah: key.$2);
      return (t == null || t.isEmpty) ? null : t;
    });

final _packStatusProvider = StreamProvider.autoDispose.family<String?, String>(
  (ref, id) => ref
      .watch(translationPackServiceProvider)
      .watchPack(id)
      .map((p) => p?.status),
);

/// Points the reader at [lang]'s translation and, if it isn't on the device
/// yet, downloads it. Read everything up front so this keeps working after
/// the calling screen is gone. Returns the edition, or null if [lang] has
/// none. Errors are swallowed: the Library screen can retry.
Future<TranslationEditionEntry?> useQuranTranslationFor(
  TranslationPackService service,
  ReaderPrefsNotifier readerPrefs,
  String lang, {
  required bool download,
}) async {
  try {
    final entry = editionForLanguage(await service.loadAllowlist(), lang);
    if (entry == null) {
      await readerPrefs.updatePrefs(
        (p) => p.copyWith(showExtraTranslation: false),
      );
      return null;
    }
    final installed = await service.isInstalled(entry.id);
    if (installed || download) {
      await readerPrefs.updatePrefs(
        (p) => p.copyWith(extraEditionId: entry.id, showExtraTranslation: true),
      );
    }
    if (!installed && download) await service.downloadAndInstall(entry);
    return entry;
  } catch (_) {
    return null;
  }
}
