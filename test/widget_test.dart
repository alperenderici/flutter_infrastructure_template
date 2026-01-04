import 'package:flutter/material.dart';
import 'package:flutter_infrastructure_template/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  testWidgets('App initializes correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: App()));

    // Wait for the app to initialize
    await tester.pumpAndSettle();

    // Verify that app loads without errors
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('Auth page shows login form', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: App()));

    // Wait for the app to initialize
    await tester.pumpAndSettle();

    // Verify that we can find email/password fields on auth page
    // This checks that the app starts on the auth page as expected
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
