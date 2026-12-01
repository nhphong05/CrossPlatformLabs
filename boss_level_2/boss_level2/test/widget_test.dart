import 'package:boss_level2/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Destini starts with two choices', (tester) async {
    await tester.pumpWidget(const DestiniApp());

    expect(find.text('DESTINI'), findsOneWidget);
    expect(find.text("I'll hitchhike."), findsOneWidget);
    expect(find.text("I'll wait for the police."), findsOneWidget);
  });
}
