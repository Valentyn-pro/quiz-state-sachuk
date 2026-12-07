import 'package:material_ui/material_ui.dart';

import '../state/quiz_scope.dart';
import 'quiz_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: HomeScreen');
    final finished = QuizScope.of(context).finished;
    if (finished) {
      return const ResultScreen();
    }
    return const QuizScreen();
  }
}
