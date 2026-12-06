import 'package:material_ui/material_ui.dart';

import '../models/question.dart';
import '../models/questions.dart';
import '../widgets/option_tile.dart';
import '../widgets/progress_text.dart';
import '../widgets/score_badge.dart';

class QuizScreen extends StatefulWidget {
  final int current;
  final int score;
  final bool confirmed;
  final ValueChanged<int> onAnswer;
  final VoidCallback onNext;

  const QuizScreen({
    super.key,
    required this.current,
    required this.score,
    required this.confirmed,
    required this.onAnswer,
    required this.onNext,
  });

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

  void _confirm() {
    widget.onAnswer(_selected!);
  }

  void _next() {
    setState(() {
      _selected = null;
    });
    widget.onNext();
  }

  Color? _color(int i, Question q) {
    final cs = Theme.of(context).colorScheme;
    if (widget.confirmed) {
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
    final q = questions[widget.current];
    final confirmed = widget.confirmed;

    VoidCallback? onPressed;
    if (confirmed) {
      onPressed = _next;
    } else if (_selected != null) {
      onPressed = _confirm;
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: ProgressText(
          current: widget.current + 1,
          total: questions.length,
        ),
        actions: [ScoreBadge(score: widget.score)],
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
                color: _color(i, q),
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
