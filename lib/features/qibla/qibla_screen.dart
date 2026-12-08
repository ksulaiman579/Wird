import '../../shared/ui/loading_skeleton.dart';
import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../../shared/ui/wird_art.dart';
import 'package:flutter/services.dart' show EventChannel;
import 'package:wird/l10n/gen/app_localizations.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../core/notifications/location_prefs.dart';
import '../../core/qibla_math.dart';
import '../../shared/glass/glass.dart';
import '../../shared/widgets/location_section.dart';
import '../../shared/ui/state_view.dart';
import '../../core/haptics.dart';

/// Qibla compass (M15.1). Native: a magnetometer-driven compass rose that
/// rotates the Qibla arrow relative to the phone's live heading. Web:
/// `DeviceOrientationEvent` support is unreliable across browsers, so it
/// shows a static bearing instead (the number + "X° from North" dial,
/// no live rotation) — this is a deliberate simplification, not a bug.
/// Both modes need a location (city-level, via [locationProvider]) to
/// compute the bearing; a disclaimer names the city used, since it's not
/// GPS-precise.
class QiblaScreen extends ConsumerWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsync = ref.watch(locationProvider);

    return GlassScaffold(
      appBar: GlassAppBar(title: Text(AppLocalizations.of(context).qiblaTitle)),
      body: locationAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (e, st) => StateView(
          kind: StateKind.error,
          message: AppLocalizations.of(context).commonFailedToLoad('$e'),
        ),
        data: (location) {
          if (location == null) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  const Center(
                    child: WirdArt('explore_icons/qibla_compass', size: 120),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context).qiblaSetCity,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  const LocationSection(forQibla: true),
                ],
              ),
            );
          }

          final bearing = qiblaBearing(
            latitude: location.lat,
            longitude: location.lng,
          );

          return Column(
            children: [
              Expanded(
                child: Center(
                  child: kIsWeb
                      ? _StaticBearingDial(bearing: bearing)
                      : _LiveCompass(
                          bearing: bearing,
                          lat: location.lat,
                          lng: location.lng,
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  AppLocalizations.of(context).qiblaBasedOn(location.name),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StaticBearingDial extends StatelessWidget {
  const _StaticBearingDial({required this.bearing});

  final double bearing;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _CompassRose(rotationDegrees: bearing),
        const SizedBox(height: 24),
        Text(
          AppLocalizations.of(context).qiblaFromNorth(bearing.round()),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ],
    );
  }
}

/// Native compass (W2-002). Prefers the OS fused rotation-vector sensor via
/// the `wird/heading` channel (tilt-compensated, true north via the World
/// Magnetic Model declination for the user's location). Falls back to the
/// raw magnetometer (flat phone, magnetic north) and then to the static
/// bearing dial if no sensor answers.
class _LiveCompass extends StatefulWidget {
  const _LiveCompass({
    required this.bearing,
    required this.lat,
    required this.lng,
  });

  final double bearing;
  final double lat;
  final double lng;

  @override
  State<_LiveCompass> createState() => _LiveCompassState();
}

class _LiveCompassState extends State<_LiveCompass> {
  static const _channel = EventChannel('wird/heading');
  StreamSubscription<dynamic>? _sub;
  Timer? _sensorTimeout;
  double? _heading;
  int _accuracy = -1;
  bool _fallback = false;
  bool _sensorFailed = false;
  bool _wasAligned = false;

  @override
  void initState() {
    super.initState();
    // Some devices/emulators have no compass sensor: the stream then never
    // emits. Fall back to the static bearing dial if nothing arrives.
    _sensorTimeout = Timer(const Duration(seconds: 4), () {
      if (mounted && _heading == null) setState(() => _sensorFailed = true);
    });
    _listenFused();
  }

  void _listenFused() {
    _sub = _channel
        .receiveBroadcastStream({'lat': widget.lat, 'lon': widget.lng})
        .listen(
          (event) {
            final m = event as Map;
            _sensorTimeout?.cancel();
            if (!mounted) return;
            setState(() {
              _heading = (m['heading'] as num).toDouble();
              _accuracy = (m['accuracy'] as num?)?.toInt() ?? -1;
            });
          },
          onError: (_) => _listenMagnetometer(),
          cancelOnError: true,
        );
  }

  void _listenMagnetometer() {
    _sub?.cancel();
    _fallback = true;
    _sub = magnetometerEventStream().listen(
      (event) {
        _sensorTimeout?.cancel();
        if (mounted) {
          setState(() => _heading = flatMagneticHeading(event.x, event.y));
        }
      },
      onError: (_) {
        _sensorTimeout?.cancel();
        if (mounted) setState(() => _sensorFailed = true);
      },
      cancelOnError: true,
    );
  }

  @override
  void dispose() {
    _sensorTimeout?.cancel();
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (_sensorFailed) return _StaticBearingDial(bearing: widget.bearing);
    if (_heading == null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(l.qiblaReadingCompass),
        ],
      );
    }

    final rotation = qiblaArrowRotation(
      bearing: widget.bearing,
      heading: _heading!,
    );
    final aligned = rotation < 3 || rotation > 357;
    if (aligned && !_wasAligned) Haptics.success();
    _wasAligned = aligned;
    // Accuracy 0/1 = unreliable/low: the magnetometer needs calibrating.
    final needsCalibration = !_fallback && _accuracy >= 0 && _accuracy <= 1;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _CompassRose(rotationDegrees: rotation, aligned: aligned),
        const SizedBox(height: 24),
        Text(
          l.qiblaFacing(_heading!.round(), widget.bearing.round()),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        if (aligned) ...[
          const SizedBox(height: 8),
          Text(
            l.qiblaAligned,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
        if (needsCalibration || _fallback) ...[
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              needsCalibration ? l.qiblaCalibrate : l.qiblaBasicCompass,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ],
    );
  }
}

class _CompassRose extends StatelessWidget {
  const _CompassRose({required this.rotationDegrees, this.aligned = false});

  final double rotationDegrees;

  /// The phone is facing the Qibla (within 3°).
  final bool aligned;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: aligned ? scheme.primaryContainer : null,
              border: Border.all(
                color: aligned ? scheme.primary : scheme.outlineVariant,
                width: aligned ? 3 : 2,
              ),
            ),
          ),
          Positioned(
            top: 8,
            child: Text(AppLocalizations.of(context).qiblaNorth),
          ),
          AnimatedRotation(
            turns: rotationDegrees / 360,
            duration: const Duration(milliseconds: 200),
            child: Icon(
              Icons.navigation_rounded,
              size: 96,
              color: scheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
