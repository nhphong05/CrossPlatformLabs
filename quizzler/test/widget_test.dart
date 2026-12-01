import 'package:flutter_test/flutter_test.dart';
import 'package:quizzler/app.dart';

void main() {
  testWidgets('answers questions, shows score, and can restart', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizzlerApp());

    expect(find.text('Câu 1 / 10'), findsOneWidget);
    expect(
      find.text('Vạn Lý Trường Thành có thể nhìn thấy từ Mặt Trăng.'),
      findsOneWidget,
    );

    await tester.tap(find.text('SAI'));
    await tester.pump();

    expect(find.text('Câu 2 / 10'), findsOneWidget);
    expect(find.text('Điểm: 1'), findsOneWidget);

    const answers = [true, true, true, false, true, true, false, false, true];
    for (final answer in answers) {
      await tester.tap(find.text(answer ? 'ĐÚNG' : 'SAI'));
      await tester.pump();
    }

    expect(find.text('Hoàn thành!'), findsOneWidget);
    expect(find.text('Bạn trả lời đúng 10 / 10 câu'), findsOneWidget);
    expect(find.text('CHƠI LẠI'), findsOneWidget);

    await tester.tap(find.text('CHƠI LẠI'));
    await tester.pump();

    expect(find.text('Câu 1 / 10'), findsOneWidget);
    expect(find.text('Điểm: 0'), findsOneWidget);
  });
}
