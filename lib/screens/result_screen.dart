import 'package:material_ui/material_ui.dart';

import '../models/questions.dart';
import '../state/quiz_scope.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ResultScreen');
    final model = QuizScope.of(context);
    final answers = model.answers;
    final mistakes = model.mistakes;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Результат'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Бали: ${model.score} з ${model.total}',
              style: textTheme.headlineSmall,
            ),
            Text('Відсоток: ${model.percent}%', style: textTheme.titleMedium),
            const SizedBox(height: 16),
            Text(
              mistakes.isEmpty ? 'Помилок немає!' : 'Помилки:',
              style: textTheme.titleMedium,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: mistakes.length,
                itemBuilder: (context, i) {
                  final index = mistakes[i];
                  final q = questions[index];
                  return ListTile(
                    title: Text(q.text),
                    subtitle: Text(
                      'Ваша відповідь: ${q.options[answers[index]]}\n'
                      'Правильна: ${q.options[q.correct]}',
                    ),
                  );
                },
              ),
            ),
            FilledButton(
              onPressed: model.restart,
              child: const Text('Пройти ще раз'),
            ),
          ],
        ),
      ),
    );
  }
}
