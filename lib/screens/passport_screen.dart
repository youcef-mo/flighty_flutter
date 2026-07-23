import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../data/mock_flights.dart';
import '../theme.dart';
import '../widgets/chips.dart';
import '../widgets/screen_header.dart';

/// The Passport tab: the all-time travel-stats card and the monthly card.
class PassportScreen extends StatelessWidget {
  const PassportScreen({
    super.key,
    required this.scrollController,
    this.runningOn = 'Flutter',
  });

  final ScrollController scrollController;
  final String runningOn;

  @override
  Widget build(BuildContext context) {
    const stats = MockFlights.stats;
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, right: 4, top: 8),
          child: ScreenHeader(title: 'Passport', profile: MockFlights.profile),
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            FlightyChip(label: 'All-Time', selected: true),
            SizedBox(width: 8),
            FlightyChip(label: '2026'),
          ],
        ),
        const SizedBox(height: 14),
        const _PassportCard(stats: stats),
        const SizedBox(height: 10),
        const _MonthCard(stats: stats),
        const SizedBox(height: 16),
        Center(
          child: Text(
            'Running on $runningOn',
            style: const TextStyle(fontSize: 11, color: FlightyColors.textGray),
          ),
        ),
      ],
    );
  }
}

class _PassportCard extends StatelessWidget {
  const _PassportCard({required this.stats});

  final TravelStats stats;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [FlightyColors.indigoTop, FlightyColors.indigoBottom],
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ALL-TIME FLIGHTY PASSPORT',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'PASSPORT · PASS · PASAPORTE',
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 1,
                        color: Colors.white.withValues(alpha: 0.55),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.ios_share,
                  size: 15, color: Colors.white.withValues(alpha: 0.85)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _Stat(
                  label: 'FLIGHTS',
                  value: '${stats.flights}',
                  sub: '${stats.longHaul} Long Haul',
                  flex: 10),
              _Stat(
                  label: 'DISTANCE',
                  value: '${groupThousands(stats.distanceKm)} km',
                  sub: stats.aroundWorld,
                  flex: 14),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _Stat(label: 'FLIGHT TIME', value: stats.flightTime, flex: 10),
              _Stat(label: 'AIRPORTS', value: '${stats.airports}', flex: 10),
              _Stat(label: 'AIRLINES', value: '${stats.airlines}', flex: 10),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'All Flight Stats',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                Text(
                  '›',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthCard extends StatelessWidget {
  const _MonthCard({required this.stats});

  final TravelStats stats;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [FlightyColors.redCardTop, FlightyColors.redCardBottom],
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${stats.monthFlights}',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.05,
                  ),
                ),
                Text(
                  stats.monthLabel,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.ios_share,
              size: 16, color: Colors.white.withValues(alpha: 0.8)),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.value,
    required this.flex,
    this.sub,
  });

  final String label;
  final String value;
  final int flex;
  final String? sub;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              letterSpacing: 0.8,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          if (sub != null)
            Text(
              sub!,
              style: TextStyle(
                fontSize: 9,
                color: Colors.white.withValues(alpha: 0.55),
              ),
            ),
        ],
      ),
    );
  }
}

/// Group a positive integer with thousands separators, e.g. 28359 -> "28,359".
String groupThousands(int value) {
  final s = value.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    b.write(s[i]);
    final remaining = s.length - 1 - i;
    if (remaining > 0 && remaining % 3 == 0) b.write(',');
  }
  return b.toString();
}
