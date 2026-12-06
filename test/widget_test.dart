import 'package:flutter_test/flutter_test.dart';

import 'package:quiz_state_sachuk/app.dart';
import 'package:quiz_state_sachuk/models/questions.dart';

void main() {
  testWidgets('Вибір відповіді і підтвердження', (WidgetTester tester) async {
    await tester.pumpWidget(const QuizApp());

    expect(find.text('Питання 1 з ${questions.length}'), findsOneWidget);
    expect(find.text('Рахунок: 0'), findsOneWidget);

    final q = questions[0];
    await tester.tap(find.text(q.options[q.correct]));
    await tester.pump();
    expect(find.text('Рахунок: 0'), findsOneWidget);

    await tester.tap(find.text('Підтвердити'));
    await tester.pump();
    expect(find.text('Рахунок: 1'), findsOneWidget);
    expect(find.text('Правильно!'), findsOneWidget);

    await tester.tap(find.text('Далі'));
    await tester.pump();
    expect(find.text('Питання 2 з ${questions.length}'), findsOneWidget);
  });
}
