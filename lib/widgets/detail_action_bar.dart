import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../theme.dart';
import 'flight_context_menu.dart';

/// The share / alerts / more cluster plus the "Add Return" pill that floats over
/// the bottom of the flight-detail sheet, standing in for the tab bar there.
class DetailActionBar extends StatelessWidget {
  const DetailActionBar({super.key, required this.flight});

  final Flight flight;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Material(
          color: FlightyColors.cardBg,
          shape: const StadiumBorder(),
          elevation: 6,
          shadowColor: Colors.black26,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _ActionIcon(Icons.ios_share, 'Share'),
                const _ActionIcon(Icons.notifications_off_outlined, 'Alerts'),
                _MoreButton(flight: flight),
              ],
            ),
          ),
        ),
        const Spacer(),
        Material(
          color: FlightyColors.blue,
          shape: const StadiumBorder(),
          elevation: 6,
          shadowColor: Colors.black26,
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: () {},
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              child: Text(
                'Add Return',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        child: Icon(icon, size: 19, color: FlightyColors.textDark),
      ),
    );
  }
}

/// The "More" icon whose menu opens flush above the bottom action bar.
class _MoreButton extends StatelessWidget {
  const _MoreButton({required this.flight});

  final Flight flight;

  Future<void> _open(BuildContext context) async {
    final box = context.findRenderObject()! as RenderBox;
    final overlay =
        Overlay.of(context).context.findRenderObject()! as RenderBox;
    final topLeft = box.localToGlobal(Offset.zero, ancestor: overlay);
    // Anchor at the button; with no room below (it sits at the screen bottom)
    // showMenu shifts the menu up to fit — i.e. above the bar.
    final position = RelativeRect.fromLTRB(
      topLeft.dx,
      topLeft.dy,
      overlay.size.width - topLeft.dx,
      overlay.size.height - topLeft.dy,
    );
    await showFlightMenu(context: context, flight: flight, position: position);
  }

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: () => _open(context),
      radius: 20,
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        child: Icon(Icons.more_horiz, size: 19, color: FlightyColors.textDark),
      ),
    );
  }
}
