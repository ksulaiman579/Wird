import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/platform/ios_web.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/glass/glass.dart';

const _dismissedKey = 'ios_install_hint_dismissed';

final _showIosHintProvider = FutureProvider.autoDispose<bool>((ref) async {
  if (!isIosBrowserNotInstalled()) return false;
  final prefs = await SharedPreferences.getInstance();
  return !(prefs.getBool(_dismissedKey) ?? false);
});

/// iPhone/iPad Safari only, when Wird is open in a tab: how to add it to
/// the Home Screen (no install prompt exists on iOS), and why it matters.
class IosInstallHint extends ConsumerWidget {
  const IosInstallHint({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!(ref.watch(_showIosHintProvider).value ?? false)) {
      return const SizedBox.shrink();
    }
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: WirdSpace.md),
      child: GlassCard(
        enableBlur: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.ios_share_rounded),
                const SizedBox(width: WirdSpace.sm),
                Expanded(
                  child: Text(
                    l.iosInstallTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: WirdSpace.xs),
            Text(l.iosInstallBody, style: theme.textTheme.bodyMedium),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool(_dismissedKey, true);
                  ref.invalidate(_showIosHintProvider);
                },
                child: Text(l.iosInstallDismiss),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
