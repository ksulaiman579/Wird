import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// "Look & feel" settings (brief: let people tune their experience).
///
/// - Page style: Fluid slides pages like iOS and follows the finger on back;
///   Classic uses Android's own transitions (predictive back on Android 13+).
///   Auto = Classic on Android, Fluid on iPhone.
/// - Blur: frosted bars, sheets and previews. Auto turns it off when the
///   phone asks for less motion or more contrast.
/// - Motion: Reduced keeps changes instant (also follows the phone's
///   "Remove animations").
enum PageStyle { auto, fluid, classic }

enum BlurMode { auto, on, off }

enum MotionMode { full, reduced }

class LookFeel {
  const LookFeel({this.page = PageStyle.auto, this.blur = BlurMode.auto, this.motion = MotionMode.full});
  final PageStyle page;
  final BlurMode blur;
  final MotionMode motion;

  LookFeel copyWith({PageStyle? page, BlurMode? blur, MotionMode? motion}) =>
      LookFeel(page: page ?? this.page, blur: blur ?? this.blur, motion: motion ?? this.motion);

  /// Page transitions for the app theme.
  PageTransitionsTheme transitions() {
    if (motion == MotionMode.reduced) {
      const fade = FadeForwardsPageTransitionsBuilder();
      return const PageTransitionsTheme(builders: {
        TargetPlatform.android: fade,
        TargetPlatform.iOS: fade,
      });
    }
    final fluid = page == PageStyle.fluid;
    return PageTransitionsTheme(builders: {
      TargetPlatform.android:
          fluid ? const CupertinoPageTransitionsBuilder() : const PredictiveBackPageTransitionsBuilder(),
      TargetPlatform.iOS: page == PageStyle.classic
          ? const FadeForwardsPageTransitionsBuilder()
          : const CupertinoPageTransitionsBuilder(),
    });
  }
}

const _kPage = 'ui.pageStyle', _kBlur = 'ui.blur', _kMotion = 'ui.motion';

class LookFeelNotifier extends AsyncNotifier<LookFeel> {
  @override
  Future<LookFeel> build() async {
    try {
      final p = await SharedPreferences.getInstance();
      T pick<T extends Enum>(List<T> values, String? name, T fallback) =>
          values.firstWhere((v) => v.name == name, orElse: () => fallback);
      return LookFeel(
        page: pick(PageStyle.values, p.getString(_kPage), PageStyle.auto),
        blur: pick(BlurMode.values, p.getString(_kBlur), BlurMode.auto),
        motion: pick(MotionMode.values, p.getString(_kMotion), MotionMode.full),
      );
    } catch (_) {
      return const LookFeel();
    }
  }

  Future<void> set(LookFeel v) async {
    state = AsyncData(v);
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_kPage, v.page.name);
      await p.setString(_kBlur, v.blur.name);
      await p.setString(_kMotion, v.motion.name);
    } catch (_) {}
  }
}

final lookFeelProvider = AsyncNotifierProvider<LookFeelNotifier, LookFeel>(LookFeelNotifier.new);

/// The effective switches for widgets below the app root.
class LookFeelScope extends InheritedWidget {
  const LookFeelScope({super.key, required this.blur, required this.reduceMotion, required super.child});

  final bool blur;
  final bool reduceMotion;

  /// Defaults (blur on, full motion) when no scope is present, e.g. in tests.
  static LookFeelScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LookFeelScope>();

  static bool blurOf(BuildContext context) => maybeOf(context)?.blur ?? false;

  static bool reduceMotionOf(BuildContext context) =>
      maybeOf(context)?.reduceMotion ?? MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  @override
  bool updateShouldNotify(LookFeelScope old) => old.blur != blur || old.reduceMotion != reduceMotion;
}

/// Wraps the app: works out blur and motion from the settings plus the
/// phone's accessibility switches.
Widget applyLookFeel(BuildContext context, LookFeel lf, Widget child) {
  final mq = MediaQuery.of(context);
  final reduce = lf.motion == MotionMode.reduced || mq.disableAnimations;
  final blur = switch (lf.blur) {
    BlurMode.on => true,
    BlurMode.off => false,
    BlurMode.auto => !reduce && !mq.highContrast,
  };
  return MediaQuery(
    data: mq.copyWith(disableAnimations: reduce),
    child: LookFeelScope(blur: blur, reduceMotion: reduce, child: child),
  );
}
