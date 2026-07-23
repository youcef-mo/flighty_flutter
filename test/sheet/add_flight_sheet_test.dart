import 'package:flighty_flutter/sheet/add_flight_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows shortcuts, frequently used, and find by route',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AddFlightSheet())),
    );
    // Flush the delayed auto-focus timer.
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Add Flight'), findsOneWidget);
    expect(find.text('Return Flight'), findsOneWidget);
    expect(find.text('FREQUENTLY USED'), findsOneWidget);
    expect(find.text('Flair'), findsOneWidget);
    expect(find.text('Find by Route'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('search field gains focus after opening', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AddFlightSheet())),
    );
    await tester.pump(const Duration(milliseconds: 400));

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.focusNode?.hasFocus, isTrue);
  });
}
