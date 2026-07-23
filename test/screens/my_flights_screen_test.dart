import 'package:flighty_flutter/data/flight.dart';
import 'package:flighty_flutter/data/mock_flights.dart';
import 'package:flighty_flutter/screens/my_flights_screen.dart';
import 'package:flighty_flutter/widgets/flight_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('renders the header and one row per flight', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MyFlightsScreen(
          scrollController: ScrollController(),
          onFlightTap: (_) {},
        ),
      ),
    );

    expect(find.text('My Flights'), findsOneWidget);
    expect(find.byType(FlightRow), findsNWidgets(MockFlights.all.length));
  });

  testWidgets('tapping a row reports the tapped flight', (tester) async {
    Flight? tapped;
    await tester.pumpWidget(
      _wrap(
        MyFlightsScreen(
          scrollController: ScrollController(),
          onFlightTap: (f) => tapped = f,
        ),
      ),
    );

    await tester.tap(find.byType(FlightRow).first);
    await tester.pump();

    expect(tapped, isNotNull);
    expect(tapped!.id, MockFlights.all.first.id);
  });

  testWidgets('long-pressing a row opens the context menu', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MyFlightsScreen(
          scrollController: ScrollController(),
          onFlightTap: (_) {},
        ),
      ),
    );

    await tester.longPress(find.byType(FlightRow).first);
    await tester.pumpAndSettle();

    expect(find.text('Share Flight'), findsOneWidget);
    expect(find.text('Delete Flight'), findsOneWidget);
  });
}
