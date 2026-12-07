import 'package:material_ui/material_ui.dart';

import '../models/question.dart';
import '../state/quiz_model.dart';
import '../state/quiz_scope.dart';
import '../widgets/option_tile.dart';
import '../widgets/progress_text.dart';
import '../widgets/score_badge.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? _selected;

  void _select(int i) {
    setState(() {
      _selected = i;
    });
  }

  void _next(QuizModel model) {
    setState(() {
      _selected = null;
    });
    model.next();
  }

  Color? _color(int i, Question q, bool confirmed) {
    final cs = Theme.of(context).colorScheme;
    if (confirmed) {
      if (i == q.correct) {
        return Colors.green.shade200;
      }
      if (i == _selected) {
        return cs.errorContainer;
      }
      return null;
    }
    if (i == _selected) {
      return cs.primaryContainer;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: QuizScreen');
    final model = QuizScope.of(context);
    final q = model.question;
    final confirmed = model.confirmed;

    VoidCallback? onPressed;
    if (confirmed) {
      onPressed = () => _next(model);
    } else if (_selected != null) {
      onPressed = () => model.answer(_selected!);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const ProgressText(),
        actions: const [ScoreBadge()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(q.text, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            for (var i = 0; i < q.options.length; i++)
              OptionTile(
                text: q.options[i],
                selected: _selected == i,
                color: _color(i, q, confirmed),
                onTap: confirmed ? null : () => _select(i),
              ),
            const SizedBox(height: 16),
            if (confirmed)
              Text(
                _selected == q.correct
                    ? 'Правильно!'
                    : 'Неправильно. Правильна відповідь: ${q.options[q.correct]}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            const Spacer(),
            FilledButton(
              onPressed: onPressed,
              child: Text(confirmed ? 'Далі' : 'Підтвердити'),
            ),
          ],
        ),
      ),
    );
  }
}
