import 'package:material_ui/material_ui.dart';

class ScoreBadge extends StatelessWidget {
  final int score;

  const ScoreBadge({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ScoreBadge');
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Chip(label: Text('Рахунок: $score')),
    );
  }
}
