import 'package:flutter/material.dart';

import '../data/flight.dart';
import 'glass_menu.dart';

/// The long-press / "More" menu on a flight, mirroring Flighty's: share and
/// airline actions on top, destructive actions at the bottom. All mock.
///
/// Rendered as a bottom-anchored liquid-glass panel (see [showGlassMenu]).
Future<void> showFlightMenu({
  required BuildContext context,
  required Flight flight,
  RelativeRect? position, // kept for API compatibility; menu is bottom-anchored
}) {
  return showGlassMenu(
    context: context,
    children: [
      const GlassMenuRow(label: 'Share Flight', trailingIcon: Icons.ios_share),
      const GlassMenuRow(label: 'Alternate Flights', trailingIcon: Icons.flight),
      GlassMenuRow(label: 'Contact ${flight.airline.name}'),
      const GlassMenuDivider(),
      GlassMenuRow(label: 'Open to ${flight.origin.code}'),
      GlassMenuRow(label: 'Open to ${flight.destination.code}'),
      const GlassMenuDivider(),
      const GlassMenuRow(
        label: 'Move to Friends',
        trailingIcon: Icons.people_outline,
      ),
      const GlassMenuRow(label: 'Report Data Issue'),
      const GlassMenuRow(label: 'Archive Flight'),
      const GlassMenuRow(
        label: 'Delete Flight',
        tint: GlassMenuColors.destructive,
      ),
    ],
  );
}
