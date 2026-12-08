import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'audio/ui_sounds.dart';

const kHapticsPref = 'ui.haptics'; // legacy on/off (read once, then replaced)
const kHapticsLevelPref = 'ui.hapticsLevel'; // 0 off, 1 light, 2 normal
const kSoundsPref = 'ui.sounds';

/// Loads the vibration and sound settings (call once at start-up).
Future<void> loadFeedbackPrefs() async {
  try {
    final p = await SharedPreferences.getInstance();
    final legacyOn = p.getBool(kHapticsPref) ?? true;
    Haptics.level = p.getInt(kHapticsLevelPref) ?? (legacyOn ? 2 : 0);
    UiSounds.enabled = p.getBool(kSoundsPref) ?? false;
  } catch (_) {}
}

Future<void> saveHapticsLevel(int level) async {
  Haptics.level = level;
  try {
    final p = await SharedPreferences.getInstance();
    await p.setInt(kHapticsLevelPref, level);
  } catch (_) {}
}

/// The app's haptic vocabulary: one feel per kind of moment, so the same
/// action always feels the same (Android and Apple haptics guidance: short,
/// crisp, consistent, optional).
///
/// | Call        | Used for                                   | Feel (Android 11+)      |
/// |-------------|--------------------------------------------|-------------------------|
/// | [selection] | moving between tabs, pickers               | very light low tick     |
/// | [tick]      | each dhikr/tasbih count                    | light tick              |
/// | [click]     | buttons, switches, cards                   | soft click              |
/// | [press]     | long-press opening a menu or preview       | rising pulse + click    |
/// | [target]    | reaching a count (33, 100) / item done     | firm double pulse       |
/// | [success]   | session or set finished, badge earned      | gentle rising pattern   |
/// | [wrong]     | recitation: a wrong or missed word         | short low thud          |
/// | [error]     | can't do that / reset                      | two quick low taps      |
///
/// [level] is the user's strength (0 off, 1 light, 2 normal); the phone's
/// own "Touch vibration" switch still applies on top.
abstract final class Haptics {
  static int level = 2;
  static const _ch = MethodChannel('wird/haptics');

  @Deprecated('Use level')
  static bool get enabled => level > 0;
  static set enabled(bool v) => level = v ? 2 : 0;

  static double get _scale => level >= 2 ? 1.0 : (level == 1 ? 0.55 : 0.0);

  static void _play(String kind, void Function() fallback) {
    if (level <= 0) return;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      _ch.invokeMethod('play', {'kind': kind, 'scale': _scale}).catchError((_) => fallback());
    } else {
      fallback();
    }
  }

  static void selection() => _play('selection', HapticFeedback.selectionClick);
  static void tick() => _play('tick', HapticFeedback.lightImpact);
  static void click() => _play('click', HapticFeedback.lightImpact);
  static void press() => _play('press', HapticFeedback.mediumImpact);
  static void target() => _play('target', HapticFeedback.mediumImpact);
  static void success() => _play('success', HapticFeedback.heavyImpact);
  static void wrong() => _play('wrong', HapticFeedback.mediumImpact);
  static void error() => _play('error', HapticFeedback.vibrate);

  /// Older names, kept so existing call sites read naturally.
  static void impact() => target();
  static void warning() => error();
}
