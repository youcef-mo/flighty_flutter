import 'package:flighty_flutter/screens/friends_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the friends list with header and chips', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FriendsScreen(scrollController: ScrollController()),
        ),
      ),
    );

    expect(find.text('Friends'), findsOneWidget);
    expect(find.text('Everyone'), findsOneWidget);
    expect(find.text('+ Add Friend'), findsOneWidget);
    expect(find.text('Sarah Chen'), findsOneWidget);
    expect(find.text('Landing in 42m'), findsOneWidget);
  });
}
