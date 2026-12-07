import 'package:material_ui/material_ui.dart';

import '../models/question.dart';
import '../models/questions.dart';

class QuizModel extends ChangeNotifier {
  final List<int> _answers = [];
  int _current = 0;

  int get current => _current;
  int get total => questions.length;
  Question get question => questions[_current];
  List<int> get answers => List.unmodifiable(_answers);
  bool get confirmed => _answers.length > _current;
  bool get finished => _current >= questions.length;

  int get score {
    var score = 0;
    for (var i = 0; i < _answers.length; i++) {
      if (_answers[i] == questions[i].correct) {
        score++;
      }
    }
    return score;
  }

  int get percent => (score * 100 / total).round();

  List<int> get mistakes {
    final list = <int>[];
    for (var i = 0; i < _answers.length; i++) {
      if (_answers[i] != questions[i].correct) {
        list.add(i);
      }
    }
    return list;
  }

  void answer(int chosen) {
    if (confirmed) {
      return;
    }
    _answers.add(chosen);
    notifyListeners();
  }

  void next() {
    _current++;
    notifyListeners();
  }

  void restart() {
    _answers.clear();
    _current = 0;
    notifyListeners();
  }
}
