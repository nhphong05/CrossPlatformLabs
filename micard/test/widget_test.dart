import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:micard/main.dart';

void main() {
  testWidgets('MiCard shows profile and contact details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MiCardApp());

    expect(find.text('Nguyễn Văn An'), findsOneWidget);
    expect(find.text('FLUTTER DEVELOPER'), findsOneWidget);
    expect(find.text('+84 912 345 678'), findsOneWidget);
    expect(find.text('hello@micard.dev'), findsOneWidget);
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byIcon(Icons.email), findsOneWidget);
  });
}
