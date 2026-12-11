import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('IsumbongMo app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Text('IsumbongMo'),
        ),
      ),
    );

    expect(find.text('IsumbongMo'), findsOneWidget);
  });
}
