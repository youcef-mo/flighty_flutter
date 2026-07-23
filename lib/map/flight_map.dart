import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

import '../data/flight.dart';
import '../theme.dart';
import 'great_circle.dart';

/// The satellite globe behind everything, same native renderer the
/// @rnmapbox version uses — plus a glowing great-circle route and
/// Flighty-style airport chips overlaid as real Flutter widgets.
class FlightMap extends StatefulWidget {
  const FlightMap({super.key, required this.flight});

  final Flight flight;

  @override
  State<FlightMap> createState() => _FlightMapState();
}

class _FlightMapState extends State<FlightMap> {
  MapboxMap? _map;
  bool _styleReady = false;

  // Screen positions for the overlay chips (logical px).
  Offset? _originPx;
  Offset? _destPx;
  Offset? _planePx;
  double _planeBearing = 0;

  bool _updateQueued = false;

  Flight get flight => widget.flight;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        MapWidget(
          key: const ValueKey('flighty-map'),
          styleUri: MapboxStyles.SATELLITE_STREETS,
          cameraOptions: CameraOptions(
            center: Point(coordinates: Position(-98.0, 51.0)),
            zoom: 1.2,
          ),
          onMapCreated: _onMapCreated,
          onStyleLoadedListener: (_) => _onStyleLoaded(),
          onCameraChangeListener: (_) => _queueChipUpdate(),
        ),

        // Space vignette so the sheet edge melts into the dark, like Flighty.
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  FlightyColors.space.withOpacity(0.55),
                  Colors.transparent,
                  Colors.transparent,
                  FlightyColors.space.withOpacity(0.6),
                ],
                stops: const [0.0, 0.22, 0.62, 1.0],
              ),
            ),
          ),
        ),

        if (_styleReady && _planePx != null)
          _positioned(
            _planePx!,
            IgnorePointer(
              child: Transform.rotate(
                // Icons.flight points up (north) by default.
                angle: _planeBearing * 3.1415926 / 180,
                child: const Icon(
                  Icons.flight,
                  color: Colors.white,
                  size: 26,
                  shadows: [Shadow(color: Colors.black54, blurRadius: 6)],
                ),
              ),
            ),
          ),
        if (_styleReady && _originPx != null)
          _positioned(
              _originPx!,
              _AirportChip(
                  label: flight.origin.city, code: flight.origin.code)),
        if (_styleReady && _destPx != null)
          _positioned(
              _destPx!,
              _AirportChip(
                  label: flight.destination.city,
                  code: flight.destination.code)),
      ],
    );
  }

  Widget _positioned(Offset center, Widget child) {
    return Positioned(
      left: center.dx,
      top: center.dy,
      child: FractionalTranslation(
        translation: const Offset(-0.5, -0.5),
        child: child,
      ),
    );
  }

  Future<void> _onMapCreated(MapboxMap map) async {
    _map = map;
    // Kill every ornament except the (required) Mapbox logo/attribution.
    await map.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
    await map.compass.updateSettings(CompassSettings(enabled: false));
  }

  Future<void> _onStyleLoaded() async {
    final map = _map;
    if (map == null) return;

    await _addRoute(map);
    setState(() => _styleReady = true);
    _queueChipUpdate();

    // Cinematic intro: drift from space down onto the route.
    await map.easeTo(
      CameraOptions(
        center: Point(
          coordinates: greatCircleMidpoint(
            flight.origin.position,
            flight.destination.position,
          ),
        ),
        zoom: 2.6,
        pitch: 0,
      ),
      MapAnimationOptions(duration: 2600),
    );
  }

  Future<void> _addRoute(MapboxMap map) async {
    final coords = greatCircle(
      flight.origin.position,
      flight.destination.position,
    );

    final geojson = jsonEncode({
      'type': 'Feature',
      'geometry': {
        'type': 'LineString',
        'coordinates': [
          for (final p in coords) [p.lng, p.lat],
        ],
      },
    });

    await map.style.addSource(GeoJsonSource(id: 'route-src', data: geojson));

    // Wide, blurred pass = glow.
    await map.style.addLayer(LineLayer(
      id: 'route-glow',
      sourceId: 'route-src',
      lineColor: FlightyColors.routeLine.value,
      lineWidth: 10,
      lineBlur: 8,
      lineOpacity: 0.55,
      lineCap: LineCap.ROUND,
      lineJoin: LineJoin.ROUND,
    ));

    // Crisp core line on top.
    await map.style.addLayer(LineLayer(
      id: 'route-core',
      sourceId: 'route-src',
      lineColor: Colors.white.value,
      lineWidth: 2.5,
      lineOpacity: 0.95,
      lineCap: LineCap.ROUND,
      lineJoin: LineJoin.ROUND,
    ));
  }

  /// Re-project chip coordinates on camera changes, coalesced to one
  /// update per frame so dragging the globe stays at full frame rate.
  void _queueChipUpdate() {
    if (_updateQueued || !_styleReady) return;
    _updateQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _updateQueued = false;
      final map = _map;
      if (map == null || !mounted) return;

      final mid = greatCircleMidpoint(
        flight.origin.position,
        flight.destination.position,
      );

      final results = await Future.wait([
        map.pixelForCoordinate(Point(coordinates: flight.origin.position)),
        map.pixelForCoordinate(Point(coordinates: flight.destination.position)),
        map.pixelForCoordinate(Point(coordinates: mid)),
      ]);

      if (!mounted) return;
      setState(() {
        _originPx = Offset(results[0].x, results[0].y);
        _destPx = Offset(results[1].x, results[1].y);
        _planePx = Offset(results[2].x, results[2].y);
        _planeBearing = bearing(mid, flight.destination.position);
      });
    });
  }
}

/// The blue "Toronto | YYZ" pill markers from the video.
class _AirportChip extends StatelessWidget {
  const _AirportChip({required this.label, required this.code});

  final String label;
  final String code;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xE6157EFB),
        borderRadius: BorderRadius.circular(7),
        boxShadow: const [
          BoxShadow(color: Colors.black38, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 6),
            Container(width: 1, height: 12, color: Colors.white38),
            const SizedBox(width: 6),
            Text(
              code,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
