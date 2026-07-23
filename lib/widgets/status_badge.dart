import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../theme.dart';

/// The leading badge on a flight row: a round glyph plus a tiny status word,
/// mirroring Flighty (IN AIR / ARRIVED / DELAYED / ON TIME).
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final FlightStatus status;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46,
      child: Column(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: FlightyColors.chipBg,
              shape: BoxShape.circle,
            ),
            child: _glyph(),
          ),
          const SizedBox(height: 3),
          Text(
            _label,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
              color: FlightyColors.textGray,
            ),
          ),
        ],
      ),
    );
  }

  Widget _glyph() {
    switch (status) {
      case FlightStatus.inAir:
        return const Icon(Icons.flight, size: 18, color: FlightyColors.blue);
      case FlightStatus.landed:
        return const Text(
          '✓',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: FlightyColors.greenTime,
          ),
        );
      case FlightStatus.delayed:
        return const Text(
          '!',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: FlightyColors.redTime,
          ),
        );
      case FlightStatus.scheduled:
        return const Icon(Icons.flight,
            size: 18, color: FlightyColors.textGray);
    }
  }

  String get _label => switch (status) {
        FlightStatus.inAir => 'IN AIR',
        FlightStatus.landed => 'ARRIVED',
        FlightStatus.delayed => 'DELAYED',
        FlightStatus.scheduled => 'ON TIME',
      };
}
