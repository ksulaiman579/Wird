import 'package:flutter/material.dart';
import 'package:wird/l10n/gen/app_localizations.dart';

import '../../core/theme/app_theme.dart';
import '../../shared/ui/app_icon.dart';

/// The reader's docked audio player (M22.3) — an emerald bar with gold
/// controls and a progress scrubber, styled after the reference render.
/// Purely presentational: the reader owns playback state and passes it in,
/// so this widget has no dependency on just_audio and is trivially testable.
class AyahPlayerBar extends StatelessWidget {
  const AyahPlayerBar({
    super.key,
    required this.playing,
    required this.position,
    required this.duration,
    required this.onPlayPause,
    required this.onPrev,
    required this.onNext,
  });

  final bool playing;
  final Duration position;
  final Duration duration;
  final VoidCallback onPlayPause;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;

  static String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString();
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final glass = Theme.of(context).extension<GlassTheme>() ?? GlassTheme.light;
    final gold = glass.chromeForeground;
    final total = duration.inMilliseconds;
    final value = total == 0
        ? 0.0
        : (position.inMilliseconds / total).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: glass.chromeColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Read-only progress (no seeking within an ayah), so a plain bar
          // instead of a slider that looks draggable but isn't.
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 10, 4, 2),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 3,
                color: gold,
                backgroundColor: gold.withValues(alpha: 0.25),
              ),
            ),
          ),
          Row(
            children: [
              Text(_fmt(position), style: TextStyle(color: gold, fontSize: 12)),
              const Spacer(),
              IconButton(
                tooltip: AppLocalizations.of(context).commonPrevious,
                icon: const AppIcon(WirdSymbol.skipBack),
                color: gold,
                onPressed: onPrev,
              ),
              IconButton(
                tooltip: playing
                    ? AppLocalizations.of(context).commonPause
                    : AppLocalizations.of(context).commonPlay,
                iconSize: 40,
                icon: AppIcon(playing ? WirdSymbol.pause : WirdSymbol.play,
                ),
                color: gold,
                onPressed: onPlayPause,
              ),
              IconButton(
                tooltip: AppLocalizations.of(context).commonNext,
                icon: const AppIcon(WirdSymbol.skipForward),
                color: gold,
                onPressed: onNext,
              ),
              const Spacer(),
              Text(_fmt(duration), style: TextStyle(color: gold, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
