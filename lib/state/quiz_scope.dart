import 'package:material_ui/material_ui.dart';

import 'quiz_model.dart';

class QuizScope extends InheritedNotifier<QuizModel> {
  const QuizScope({
    super.key,
    required QuizModel super.notifier,
    required super.child,
  });

  static QuizModel of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<QuizScope>();
    return scope!.notifier!;
  }
}
