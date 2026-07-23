import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/flight.dart';
import '../theme.dart';
import 'chips.dart';
import 'flight_context_menu.dart';
import 'status_badge.dart';

/// One compact flight in the My Flights list: status badge, airline + number,
/// trailing status fragment, city route, and the two endpoint stamps. Tap opens
/// the detail; long-press opens the context menu.
class FlightRow extends StatefulWidget {
  const FlightRow({super.key, required this.flight, required this.onTap});

  final Flight flight;
  final VoidCallback onTap;

  @override
  State<FlightRow> createState() => _FlightRowState();
}

class _FlightRowState extends State<FlightRow> {
  // The last pointer-down position, captured passively so it never competes
  // with the InkWell's tap/long-press in the gesture arena.
  Offset _downPosition = Offset.zero;

  Future<void> _openMenu() async {
    HapticFeedback.selectionClick();
    if (!mounted) return;
    final overlay =
        Overlay.of(context).context.findRenderObject()! as RenderBox;
    final position = RelativeRect.fromLTRB(
      _downPosition.dx,
      _downPosition.dy,
      overlay.size.width - _downPosition.dx,
      overlay.size.height - _downPosition.dy,
    );
    await showFlightMenu(
      context: context,
      flight: widget.flight,
      position: position,
    );
  }

  @override
  Widget build(BuildContext context) {
    final flight = widget.flight;
    final (label, value, valueTint) = _trailingStatus(flight);
    final timeTint = flight.late || flight.status == FlightStatus.delayed
        ? FlightyColors.redTime
        : FlightyColors.greenTime;

    return Listener(
      onPointerDown: (e) => _downPosition = e.position,
      child: InkWell(
        onTap: widget.onTap,
        onLongPress: _openMenu,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              StatusBadge(status: flight.status),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AirlineBadge(airline: flight.airline, size: 15),
                        const SizedBox(width: 6),
                        Text(
                          flight.number,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.6,
                            color: FlightyColors.textGray,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          label,
                          style: const TextStyle(
                            fontSize: 12,
                            color: FlightyColors.textGray,
                          ),
                        ),
                        Text(
                          value,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: valueTint,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      flight.cityRoute,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: FlightyColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        _EndpointStamp(
                          code: flight.origin.code,
                          time: flight.departTime,
                          tint: timeTint,
                        ),
                        const SizedBox(width: 12),
                        _EndpointStamp(
                          code: flight.destination.code,
                          time: flight.arriveTime +
                              (flight.arrivesNextDay ? ' ⁺¹' : ''),
                          tint: timeTint,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The trailing "Landing in 2h 31m" / "Arrived 7:33 PM" fragment of a row.
(String, String, Color) _trailingStatus(Flight flight) {
  switch (flight.status) {
    case FlightStatus.inAir:
      return (
        'Landing in ',
        flight.landingIn ?? '',
        flight.late ? FlightyColors.redTime : FlightyColors.greenTime,
      );
    case FlightStatus.landed:
      return ('Arrived ', flight.arriveTime, FlightyColors.textDark);
    case FlightStatus.delayed:
      return ('Now departs ', flight.departTime, FlightyColors.redTime);
    case FlightStatus.scheduled:
      return ('Departs ', flight.departTime, FlightyColors.greenTime);
  }
}

class _EndpointStamp extends StatelessWidget {
  const _EndpointStamp({
    required this.code,
    required this.time,
    required this.tint,
  });

  final String code;
  final String time;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          '$code $time',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: tint,
          ),
        ),
      ],
    );
  }
}
