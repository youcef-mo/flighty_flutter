import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../theme.dart';

/// Small rounded filter chip used on the Passport and Friends headers.
class FlightyChip extends StatelessWidget {
  const FlightyChip({super.key, required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: selected ? FlightyColors.textDark : FlightyColors.chipBg,
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : FlightyColors.textGray,
        ),
      ),
    );
  }
}

/// Circular airline badge showing the two-letter code on the brand color.
class AirlineBadge extends StatelessWidget {
  const AirlineBadge({super.key, required this.airline, this.size = 30});

  final Airline airline;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: airline.color, shape: BoxShape.circle),
      child: Text(
        airline.code,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.36,
          fontWeight: FontWeight.bold,
          height: 1,
        ),
      ),
    );
  }
}

/// The colored status word ("On Time" / "Delayed" / …) in its semantic tint.
class StatusText extends StatelessWidget {
  const StatusText({super.key, required this.status, this.text});

  final FlightStatus status;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? status.label,
      style: TextStyle(
        color: status.tint,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
