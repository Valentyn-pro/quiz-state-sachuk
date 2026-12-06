import 'package:material_ui/material_ui.dart';

import '../models/questions.dart';

class ResultScreen extends StatelessWidget {
  final List<int> answers;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.answers,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ResultScreen');
    var score = 0;
    final mistakes = <int>[];
    for (var i = 0; i < questions.length; i++) {
      if (answers[i] == questions[i].correct) {
        score++;
      } else {
        mistakes.add(i);
      }
    }
    final percent = (score * 100 / questions.length).round();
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
              'Бали: $score з ${questions.length}',
              style: textTheme.headlineSmall,
            ),
            Text('Відсоток: $percent%', style: textTheme.titleMedium),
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
              onPressed: onRestart,
              child: const Text('Пройти ще раз'),
            ),
          ],
        ),
      ),
    );
  }
}
