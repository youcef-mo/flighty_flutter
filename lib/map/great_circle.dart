import 'dart:math' as math;

import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

/// Spherical linear interpolation between two coordinates.
/// Produces the same curved route Flighty draws on the globe.
List<Position> greatCircle(Position a, Position b, {int steps = 96}) {
  final lat1 = _rad(a.lat.toDouble());
  final lon1 = _rad(a.lng.toDouble());
  final lat2 = _rad(b.lat.toDouble());
  final lon2 = _rad(b.lng.toDouble());

  final d = 2 *
      math.asin(math.sqrt(
        math.pow(math.sin((lat1 - lat2) / 2), 2) +
            math.cos(lat1) *
                math.cos(lat2) *
                math.pow(math.sin((lon1 - lon2) / 2), 2),
      ));

  if (d == 0) return [a, b];

  final points = <Position>[];
  for (var i = 0; i <= steps; i++) {
    final f = i / steps;
    final s1 = math.sin((1 - f) * d) / math.sin(d);
    final s2 = math.sin(f * d) / math.sin(d);

    final x = s1 * math.cos(lat1) * math.cos(lon1) +
        s2 * math.cos(lat2) * math.cos(lon2);
    final y = s1 * math.cos(lat1) * math.sin(lon1) +
        s2 * math.cos(lat2) * math.sin(lon2);
    final z = s1 * math.sin(lat1) + s2 * math.sin(lat2);

    final lat = math.atan2(z, math.sqrt(x * x + y * y));
    final lon = math.atan2(y, x);
    points.add(Position(_deg(lon), _deg(lat)));
  }
  return points;
}

/// Midpoint of the arc — used to place the plane marker.
Position greatCircleMidpoint(Position a, Position b) =>
    greatCircle(a, b, steps: 2)[1];

/// Initial bearing at [from] toward [to], in degrees (for plane rotation).
double bearing(Position from, Position to) {
  final lat1 = _rad(from.lat.toDouble());
  final lat2 = _rad(to.lat.toDouble());
  final dLon = _rad((to.lng - from.lng).toDouble());

  final y = math.sin(dLon) * math.cos(lat2);
  final x = math.cos(lat1) * math.sin(lat2) -
      math.sin(lat1) * math.cos(lat2) * math.cos(dLon);
  return (_deg(math.atan2(y, x)) + 360) % 360;
}

double _rad(double d) => d * math.pi / 180;
double _deg(double r) => r * 180 / math.pi;
