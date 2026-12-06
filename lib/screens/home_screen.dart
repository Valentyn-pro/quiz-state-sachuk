import 'package:material_ui/material_ui.dart';

import '../models/questions.dart';
import 'quiz_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<int> _answers = [];
  int _current = 0;

  int get _score {
    var score = 0;
    for (var i = 0; i < _answers.length; i++) {
      if (_answers[i] == questions[i].correct) {
        score++;
      }
    }
    return score;
  }

  void _answer(int chosen) {
    setState(() {
      _answers.add(chosen);
    });
  }

  void _next() {
    setState(() {
      _current++;
    });
  }

  void _restart() {
    setState(() {
      _answers.clear();
      _current = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: HomeScreen');
    if (_current >= questions.length) {
      return ResultScreen(answers: _answers, onRestart: _restart);
    }
    return QuizScreen(
      current: _current,
      score: _score,
      confirmed: _answers.length > _current,
      onAnswer: _answer,
      onNext: _next,
    );
  }
}
