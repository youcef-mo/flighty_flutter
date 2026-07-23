import 'package:flighty_flutter/screens/passport_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('groupThousands inserts separators', () {
    expect(groupThousands(28359), '28,359');
    expect(groupThousands(999), '999');
    expect(groupThousands(1000000), '1,000,000');
  });

  testWidgets('renders passport stats', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PassportScreen(scrollController: ScrollController()),
        ),
      ),
    );

    expect(find.text('Passport'), findsOneWidget);
    expect(find.text('All-Time'), findsOneWidget);
    expect(find.text('28,359 km'), findsOneWidget);
    expect(find.text('flights in July'), findsOneWidget);
  });
}
