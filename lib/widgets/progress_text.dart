import 'package:material_ui/material_ui.dart';

import '../state/quiz_scope.dart';

class ProgressText extends StatelessWidget {
  const ProgressText({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ProgressText');
    final model = QuizScope.of(context);
    return Text('Питання ${model.current + 1} з ${model.total}');
  }
}
