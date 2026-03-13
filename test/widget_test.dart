// This is a basic Flutter widget test for Smart Class Check-in App.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_class_checkin/main.dart';

void main() {
  testWidgets('Home screen displays welcome message', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SmartClassCheckInApp());

    // Verify that the app bar title is displayed
    expect(find.text('Smart Class Check-in'), findsOneWidget);

    // Verify that the welcome message is displayed
    expect(find.text('Welcome to Smart Class Check-in'), findsOneWidget);

    // Verify that both action buttons are present
    expect(find.text('Check-in Before Class'), findsOneWidget);
    expect(find.text('Finish Class After Session'), findsOneWidget);
  });

  testWidgets('Check-in button navigates to check-in screen', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const SmartClassCheckInApp());

    // Find and tap the Check-in button
    await tester.tap(find.text('Check-in Before Class'));
    await tester.pumpAndSettle();

    // Verify we're on the Check-in screen
    expect(find.text('Class Check-in'), findsOneWidget);
    expect(find.text('What I Learned Today'), findsNothing); // Not on reflection screen
  });

  testWidgets('Finish Class button navigates to finish screen', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const SmartClassCheckInApp());

    // Find and tap the Finish Class button
    await tester.tap(find.text('Finish Class After Session'));
    await tester.pumpAndSettle();

    // Verify we're on the Finish Class screen
    expect(find.text('Finish Class'), findsOneWidget);
  });

  testWidgets('Back button returns to home screen', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const SmartClassCheckInApp());

    // Navigate to Check-in screen
    await tester.tap(find.text('Check-in Before Class'));
    await tester.pumpAndSettle();

    // Find and tap the back button
    final backButton = find.byIcon(Icons.arrow_back);
    expect(backButton, findsOneWidget);
    await tester.tap(backButton);
    await tester.pumpAndSettle();

    // Verify we're back on home screen
    expect(find.text('Smart Class Check-in'), findsOneWidget);
    expect(find.text('Welcome to Smart Class Check-in'), findsOneWidget);
  });
}
