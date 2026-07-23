import 'package:flighty_flutter/data/mock_flights.dart';
import 'package:flighty_flutter/widgets/detail_action_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows Add Return and opens the More menu', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: DetailActionBar(flight: MockFlights.live),
          ),
        ),
      ),
    );

    expect(find.text('Add Return'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.more_horiz));
    await tester.pumpAndSettle();

    expect(find.text('Delete Flight'), findsOneWidget);
    expect(find.text('Move to Friends'), findsOneWidget);
  });
}
