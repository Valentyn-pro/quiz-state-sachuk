import 'package:material_ui/material_ui.dart';

import '../state/quiz_scope.dart';

class ScoreBadge extends StatelessWidget {
  const ScoreBadge({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ScoreBadge');
    final score = QuizScope.of(context).score;
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Chip(label: Text('Рахунок: $score')),
    );
  }
}
