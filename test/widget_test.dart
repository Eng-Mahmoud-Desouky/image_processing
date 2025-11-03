// This is a basic Flutter widget test for the Image Processing App.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:image_processing/main.dart';

void main() {
  testWidgets('Image Editor screen loads successfully', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    // Wrap with ProviderScope since the app uses Riverpod
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    // Verify that the app bar with title is present.
    expect(find.text('Image Editor'), findsOneWidget);

    // Verify that the floating action button (camera) is present.
    expect(find.byIcon(Icons.camera_alt), findsOneWidget);

    // Verify that the app renders without errors.
    expect(find.byType(MyApp), findsOneWidget);
  });
}
