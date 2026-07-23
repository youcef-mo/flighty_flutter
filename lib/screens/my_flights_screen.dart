import 'package:flutter/material.dart';

import '../data/flight.dart';
import '../data/mock_flights.dart';
import '../widgets/flight_row.dart';
import '../widgets/screen_header.dart';

/// The My Flights tab: a flat run of compact flight rows (upcoming then past),
/// with no day/section headers — exactly as Flighty lists them.
class MyFlightsScreen extends StatelessWidget {
  const MyFlightsScreen({
    super.key,
    required this.scrollController,
    required this.onFlightTap,
  });

  final ScrollController scrollController;
  final ValueChanged<Flight> onFlightTap;

  @override
  Widget build(BuildContext context) {
    final flights = [...MockFlights.upcoming, ...MockFlights.past];
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.only(top: 4, bottom: 120),
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
          child:
              ScreenHeader(title: 'My Flights', profile: MockFlights.profile),
        ),
        for (final flight in flights)
          FlightRow(flight: flight, onTap: () => onFlightTap(flight)),
      ],
    );
  }
}
