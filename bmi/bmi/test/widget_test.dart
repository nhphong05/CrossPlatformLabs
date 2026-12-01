import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bmi/main.dart';

void main() {
  testWidgets('calculates and displays a normal BMI', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BMIApp());

    await tester.ensureVisible(find.text('TÍNH CHỈ SỐ BMI'));
    await tester.tap(find.text('TÍNH CHỈ SỐ BMI'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('bmi-result')), findsOneWidget);
    expect(find.text('22.5'), findsOneWidget);
    expect(find.text('BÌNH THƯỜNG'), findsOneWidget);
  });
}
