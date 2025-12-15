import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  group('Widget test', () {

    testWidgets('Header matches <Group>: <Name>`s last Flutter App', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.text('IPZ-31: Kateryna`s last Flutter App'), findsOneWidget);
    });

    testWidgets('FloatingActionButton has camera_alt_outlined icon', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.widgetWithIcon(FloatingActionButton, Icons.camera_alt_outlined), findsOneWidget);
    });

    testWidgets('Counter increments by 2', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.text('0'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.camera_alt_outlined));
      await tester.pump();
      expect(find.text('2'), findsOneWidget);
    });
  });
}
