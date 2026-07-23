import 'package:flighty_flutter/data/mock_flights.dart';
import 'package:flighty_flutter/widgets/screen_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tapping the avatar opens the account menu', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ScreenHeader(title: 'My Flights', profile: MockFlights.profile),
        ),
      ),
    );

    expect(find.text('My Flights'), findsOneWidget);

    await tester.tap(find.byType(ProfileAvatar));
    await tester.pumpAndSettle();

    expect(find.text('Edit Profile'), findsOneWidget);
    expect(find.text('Manage Friends'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
