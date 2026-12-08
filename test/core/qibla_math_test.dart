import 'dart:math' as math;
import 'package:flutter_test/flutter_test.dart';

import 'package:wird/core/qibla_math.dart';

void main() {
  group('qiblaBearing', () {
    test('due south of the Kaaba (same longitude) points due north', () {
      final bearing = qiblaBearing(latitude: 0, longitude: kaabaLongitude);
      expect(bearing, closeTo(0, 0.001));
    });

    test('due north of the Kaaba (same longitude) points due south', () {
      final bearing = qiblaBearing(latitude: 40, longitude: kaabaLongitude);
      expect(bearing, closeTo(180, 0.001));
    });

    test('London', () {
      final bearing = qiblaBearing(latitude: 51.5074, longitude: -0.1278);
      expect(bearing, closeTo(118.987, 0.01));
    });

    test('New York', () {
      final bearing = qiblaBearing(latitude: 40.7128, longitude: -74.0060);
      expect(bearing, closeTo(58.482, 0.01));
    });

    test('Jakarta', () {
      final bearing = qiblaBearing(latitude: -6.2088, longitude: 106.8456);
      expect(bearing, closeTo(295.152, 0.01));
    });

    test('Sydney', () {
      final bearing = qiblaBearing(latitude: -33.8688, longitude: 151.2093);
      expect(bearing, closeTo(277.5, 0.01));
    });

    test('result is always normalized to [0, 360)', () {
      final bearing = qiblaBearing(latitude: -33.8688, longitude: 151.2093);
      expect(bearing, greaterThanOrEqualTo(0));
      expect(bearing, lessThan(360));
    });
  });
  group('W2-002 Qibla cross-check', () {
    // Published Qibla bearings (degrees from true north), ±1°.
    const cities = {
      'Manama': [26.2235, 50.5876, 246.2], // halaltrip.com, timesprayer.com
      'London': [51.5074, -0.1278, 118.99],
      'New York': [40.7128, -74.0060, 58.48],
      'Jakarta': [-6.2088, 106.8456, 295.15],
      'Sydney': [-33.8688, 151.2093, 277.5],
      'Cape Town': [-33.9249, 18.4241, 23.0],
    };
    cities.forEach((name, c) {
      test(name, () {
        final b = qiblaBearing(latitude: c[0], longitude: c[1]);
        expect(b, closeTo(_vectorBearing(c[0], c[1]), 0.01),
            reason: 'two formulas disagree');
        expect(b, closeTo(c[2], 1.0), reason: 'published value');
      });
    });

    test('flat heading: north, east, south, west (not mirrored)', () {
      // Field points north. Phone top edge = facing direction.
      expect(flatMagneticHeading(0, 30), closeTo(0, 0.001)); // facing N
      expect(flatMagneticHeading(-30, 0), closeTo(90, 0.001)); // facing E
      expect(flatMagneticHeading(0, -30), closeTo(180, 0.001)); // facing S
      expect(flatMagneticHeading(30, 0), closeTo(270, 0.001)); // facing W
    });

    test('arrow rotation wraps correctly', () {
      expect(qiblaArrowRotation(bearing: 254, heading: 254), 0);
      expect(qiblaArrowRotation(bearing: 10, heading: 350), closeTo(20, 1e-9));
      expect(qiblaArrowRotation(bearing: 350, heading: 10), closeTo(340, 1e-9));
    });
  });

}

// --- W2-002 (2026-11-26): independent cross-check + heading fallback ---

/// Same great-circle bearing computed a different way (3-D vectors), so a
/// shared mistake in one formula can't hide in both.
double _vectorBearing(double lat, double lon) {
  double r(double d) => d * math.pi / 180;
  List<double> v(double la, double lo) =>
      [math.cos(r(la)) * math.cos(r(lo)), math.cos(r(la)) * math.sin(r(lo)), math.sin(r(la))];
  List<double> cross(List<double> a, List<double> b) => [
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
      ];
  double dot(List<double> a, List<double> b) =>
      a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  final p = v(lat, lon);
  final k = v(kaabaLatitude, kaabaLongitude);
  final north = cross(cross(p, [0, 0, 1]), p); // local north direction
  final east = cross([0, 0, 1], p);
  final toK = cross(cross(p, k), p); // great-circle direction towards K
  final deg = math.atan2(dot(toK, east), dot(toK, north)) * 180 / math.pi;
  return (deg + 360) % 360;
}

