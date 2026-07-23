import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../theme.dart';
import '../widgets/bits.dart';

/// The expanded flight view: every section visible in the reference video —
/// arrival banner, YYZ/YVR rows with the giant green times and gate pills,
/// booking row, delay histogram with animated bars, "Where's My Plane?"
/// card, timetable stub, and the sticky share / Add Return footer.
class FlightDetail extends StatelessWidget {
  const FlightDetail({
    super.key,
    required this.flight,
    required this.scrollController,
    required this.onClose,
  });

  final Flight flight;
  final ScrollController scrollController;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 110),
          children: [
            _Header(flight: flight, onClose: onClose),
            const SizedBox(height: 10),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ArrivalBanner(flight: flight),
                  const SizedBox(height: 6),
                  _AirportRow(
                    airport: flight.origin,
                    time: flight.departTime,
                    gate: flight.departGate,
                    terminal: flight.departTerminal,
                    caption: 'On Time  ·  Departed ${flight.departTime}',
                    departing: true,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        const SizedBox(width: 4),
                        const Icon(Icons.schedule,
                            size: 13, color: FlightyColors.textSecondary),
                        const SizedBox(width: 6),
                        Text('${flight.duration}  ·  ${flight.distance}',
                            style: FlightyText.caption),
                      ],
                    ),
                  ),
                  _AirportRow(
                    airport: flight.destination,
                    time: flight.arriveTime,
                    gate: flight.arriveGate,
                    terminal: flight.arriveTerminal,
                    caption: 'On Time  ·  Arrived ${flight.arriveTime}',
                    departing: false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const _BookingRow(),
            const SizedBox(height: 10),
            _Card(child: _DelayStats(flight: flight)),
            const SizedBox(height: 10),
            _WheresMyPlane(flight: flight),
            const SizedBox(height: 10),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Detailed Timetable',
                      style: FlightyText.cardTitle),
                  const SizedBox(height: 2),
                  Text('Scheduled, Estimated, Predicted, and Actual',
                      style: FlightyText.caption),
                  const SizedBox(height: 12),
                  const Text('DEPART', style: FlightyText.overline),
                  const SizedBox(height: 6),
                  _timetableRow('Scheduled', flight.departTime),
                  _timetableRow('Actual', flight.departTime),
                  const SizedBox(height: 10),
                  const Text('ARRIVE', style: FlightyText.overline),
                  const SizedBox(height: 6),
                  _timetableRow('Scheduled', flight.arriveTime),
                  _timetableRow('Actual', flight.arriveTime),
                ],
              ),
            ),
          ],
        ),
        Positioned(left: 0, right: 0, bottom: 0, child: _Footer()),
      ],
    );
  }

  Widget _timetableRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: FlightyText.caption),
          Text(value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                fontFeatures: [FontFeature.tabularFigures()],
              )),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.flight, required this.onClose});

  final Flight flight;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AirlineRoundel(),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${flight.flightNumber}  ·  ${flight.dateLabel}',
                  style: FlightyText.overline),
              const SizedBox(height: 1),
              Text(flight.routeTitle,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  )),
            ],
          ),
        ),
        RoundIconButton(icon: Icons.close, onTap: onClose),
      ],
    );
  }
}

class _ArrivalBanner extends StatelessWidget {
  const _ArrivalBanner({required this.flight});
  final Flight flight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: FlightyColors.statusGreenBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(flight.statusLine,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: FlightyColors.timeGreen,
                    )),
                const SizedBox(height: 2),
                Text(flight.subStatusLine, style: FlightyText.caption),
              ],
            ),
          ),
          const Icon(Icons.chevron_right,
              color: FlightyColors.textSecondary, size: 20),
        ],
      ),
    );
  }
}

class _AirportRow extends StatelessWidget {
  const _AirportRow({
    required this.airport,
    required this.time,
    required this.gate,
    required this.terminal,
    required this.caption,
    required this.departing,
  });

  final Airport airport;
  final String time;
  final String gate;
  final String terminal;
  final String caption;
  final bool departing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: FlightyColors.textPrimary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 7),
                    Text('${airport.code} · ${airport.name}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        )),
                  ],
                ),
                const SizedBox(height: 6),
                Text(time, style: FlightyText.bigTime),
                const SizedBox(height: 4),
                Text(caption, style: FlightyText.caption),
              ],
            ),
          ),
          GatePill(gate: gate, terminal: terminal, departing: departing),
        ],
      ),
    );
  }
}

class _BookingRow extends StatelessWidget {
  const _BookingRow();

  @override
  Widget build(BuildContext context) {
    Widget tile(String title, Widget trailing) => Expanded(
          child: _Card(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      )),
                ),
                trailing,
              ],
            ),
          ),
        );

    return Row(
      children: [
        tile(
          'Booking Code',
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: FlightyColors.blue.withOpacity(0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text('PASTE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: FlightyColors.blue,
                )),
          ),
        ),
        const SizedBox(width: 10),
        tile('Seat', const Icon(Icons.check, size: 16)),
      ],
    );
  }
}

class _DelayStats extends StatelessWidget {
  const _DelayStats({required this.flight});
  final Flight flight;

  Color _color(String key) => switch (key) {
        'green' => FlightyColors.barGreen,
        'lightGreen' => FlightyColors.barLightGreen,
        'yellow' => FlightyColors.barYellow,
        'orange' => FlightyColors.barOrange,
        'red' => FlightyColors.barRed,
        _ => FlightyColors.barGrey,
      };

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _summaryStat(Icons.schedule, flight.onTimePct),
            _summaryStat(Icons.timer_outlined, flight.avgDelay),
            _summaryStat(Icons.flight, '${flight.trackedFlights}'),
          ],
        ),
        const SizedBox(height: 14),
        for (final b in flight.delayBuckets)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                SizedBox(
                  width: 74,
                  child: Text(b.label, style: FlightyText.caption),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Stack(
                      children: [
                        Container(height: 8, color: const Color(0xFFECECF1)),
                        // Bars sweep in on first build — the micro-detail
                        // that reads as "native quality" in a screen recording.
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: b.pct / 100),
                          duration: const Duration(milliseconds: 700),
                          curve: Curves.easeOutCubic,
                          builder: (context, t, _) => FractionallySizedBox(
                            widthFactor: t.clamp(0.004, 1),
                            child:
                                Container(height: 8, color: _color(b.colorKey)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 40,
                  child: Text('${b.pct}%',
                      textAlign: TextAlign.end, style: FlightyText.caption),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _summaryStat(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 15, color: FlightyColors.textSecondary),
        const SizedBox(width: 5),
        Text(value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
      ],
    );
  }
}

class _WheresMyPlane extends StatelessWidget {
  const _WheresMyPlane({required this.flight});
  final Flight flight;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF3D7BC0), Color(0xFF9FC4E8)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Where's My Plane?",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      )),
                  const SizedBox(height: 2),
                  Text('${flight.aircraft} · ${flight.registration}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      )),
                  Text(flight.aircraftAge,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white60,
                      )),
                ],
              ),
            ),
            // Aircraft silhouette (drawn — no licensed photography).
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Icon(Icons.flight, size: 96, color: Colors.white),
              ),
            ),
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: FlightyColors.chipGreen,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_outline,
                            size: 13, color: Colors.white),
                        SizedBox(width: 4),
                        Text('NO ISSUE',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Looking good! The aircraft is en route with only very minor delays.',
                    style: TextStyle(fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          14, 10, 14, 10 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: FlightyColors.sheetBg.withOpacity(0.94),
        border: const Border(top: BorderSide(color: Color(0xFFE3E3E8))),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Row(
              children: [
                RoundIconButton(icon: Icons.ios_share),
                SizedBox(width: 4),
                RoundIconButton(icon: Icons.notifications_off_outlined),
                SizedBox(width: 4),
                RoundIconButton(icon: Icons.more_horiz),
              ],
            ),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Scheduled', style: FlightyText.caption),
              const Text('5:30 PM',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(width: 12),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: FlightyColors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
            ),
            onPressed: () {},
            child: const Text('Add Return',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

/// Plain white rounded card used across the detail view.
class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(14)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: FlightyColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
