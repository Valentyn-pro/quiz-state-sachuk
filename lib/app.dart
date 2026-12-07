import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'state/quiz_model.dart';
import 'state/quiz_scope.dart';

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  final QuizModel _model = QuizModel();

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: QuizApp');
    return QuizScope(
      notifier: _model,
      child: MaterialApp(
        title: 'Вікторина',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
