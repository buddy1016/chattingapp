import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:new_project/Pages/WelcomePage.dart';

void main() {
  testWidgets('Renders WelcomePage correctly', (WidgetTester tester) async {
    // Build the app and trigger a frame
    await tester.pumpWidget(MaterialApp(home: WelcomePage()));

    // Verify if "Welcome" text exists (Modify based on actual UI)
    expect(find.text("Welcome"), findsOneWidget);

    // Verify if the login button is present (Modify based on actual UI)
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
