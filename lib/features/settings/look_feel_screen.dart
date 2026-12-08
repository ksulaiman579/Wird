import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/audio/ui_sounds.dart';
import '../../core/haptics.dart';
import '../../core/look_feel.dart';
import '../../shared/glass/glass.dart';

/// Settings → Look & feel: how the app moves, vibrates and looks.
class LookFeelScreen extends ConsumerStatefulWidget {
  const LookFeelScreen({super.key});

  @override
  ConsumerState<LookFeelScreen> createState() => _LookFeelScreenState();
}

class _LookFeelScreenState extends ConsumerState<LookFeelScreen> {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lf = ref.watch(lookFeelProvider).value ?? const LookFeel();
    final n = ref.read(lookFeelProvider.notifier);
    final t = Theme.of(context).textTheme;

    Widget section(String title, String desc, Widget control) => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: t.titleSmall),
            const SizedBox(height: 2),
            Text(desc, style: t.bodySmall),
            const SizedBox(height: 10),
            SizedBox(width: double.infinity, child: control),
          ]),
        );

    SegmentedButton<T> seg<T>(List<(T, String)> items, T value, ValueChanged<T> onChanged) =>
        SegmentedButton<T>(
          showSelectedIcon: false,
          segments: [for (final (v, label) in items) ButtonSegment(value: v, label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis))],
          selected: {value},
          onSelectionChanged: (s) {
            Haptics.selection();
            onChanged(s.first);
          },
        );

    return GlassScaffold(
      appBar: GlassAppBar(title: Text(l.lookFeelTitle)),
      body: ListView(children: [
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            section(
              l.lookFeelPageStyle,
              l.lookFeelPageStyleDesc,
              seg([(PageStyle.auto, l.lookFeelAuto), (PageStyle.fluid, l.lookFeelFluid), (PageStyle.classic, l.lookFeelClassic)],
                  lf.page, (v) => n.set(lf.copyWith(page: v))),
            ),
            section(
              l.lookFeelHaptics,
              l.lookFeelHapticsDesc,
              seg([(0, l.lookFeelOff), (1, l.lookFeelLight), (2, l.lookFeelNormal)], Haptics.level, (v) async {
                await saveHapticsLevel(v);
                setState(() {});
                Haptics.target(); // let them feel the new strength
              }),
            ),
            section(
              l.lookFeelBlur,
              l.lookFeelBlurDesc,
              seg([(BlurMode.auto, l.lookFeelAuto), (BlurMode.on, l.lookFeelOn), (BlurMode.off, l.lookFeelOff)],
                  lf.blur, (v) => n.set(lf.copyWith(blur: v))),
            ),
            section(
              l.lookFeelMotion,
              l.lookFeelMotionDesc,
              seg([(MotionMode.full, l.lookFeelFull), (MotionMode.reduced, l.lookFeelReduced)],
                  lf.motion, (v) => n.set(lf.copyWith(motion: v))),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.settingsSounds),
              subtitle: Text(l.settingsSoundsDesc),
              value: UiSounds.enabled,
              onChanged: (v) async {
                setState(() => UiSounds.enabled = v);
                (await SharedPreferences.getInstance()).setBool(kSoundsPref, v);
                if (v) UiSounds.tick();
              },
            ),
          ]),
        ),
        const SizedBox(height: 12),
        Text(l.lookFeelTextHint, style: t.bodySmall),
      ]),
    );
  }
}
