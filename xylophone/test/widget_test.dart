import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:xylophone/main.dart';

void main() {
  testWidgets('Xylophone shows seven note buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(TextButton), findsNWidgets(7));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
