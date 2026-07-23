import 'package:flutter/material.dart';

import '../theme.dart';

/// Air-Canada-style red roundel (drawn, no image assets).
class AirlineRoundel extends StatelessWidget {
  const AirlineRoundel({super.key, this.size = 26});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0xFFD8232A),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(Icons.spa, color: Colors.white, size: size * 0.6),
    );
  }
}

/// Yellow gate pill: "↗ D40" with terminal caption underneath.
class GatePill extends StatelessWidget {
  const GatePill({
    super.key,
    required this.gate,
    required this.terminal,
    required this.departing,
  });

  final String gate;
  final String terminal;
  final bool departing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: FlightyColors.gateYellowBg,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                departing ? Icons.north_east : Icons.south_east,
                size: 14,
                color: FlightyColors.gateYellowFg,
              ),
              const SizedBox(width: 3),
              Text(
                gate,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: FlightyColors.gateYellowFg,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(terminal, style: FlightyText.caption),
      ],
    );
  }
}

/// Round icon button used in the sheet header / footer.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key, required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.05),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 19, color: FlightyColors.textPrimary),
        ),
      ),
    );
  }
}
