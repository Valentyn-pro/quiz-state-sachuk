import 'question.dart';

const questions = [
  Question(
    text: 'Яка мова програмування використовується у Flutter?',
    options: ['Java', 'Kotlin', 'Dart', 'Swift'],
    correct: 2,
  ),
  Question(
    text: 'Який віджет може змінювати свій стан?',
    options: ['StatelessWidget', 'StatefulWidget', 'Text'],
    correct: 1,
  ),
  Question(
    text: 'Що робить метод setState?',
    options: [
      'Перебудовує віджет з новим станом',
      'Видаляє віджет',
      'Закриває екран',
    ],
    correct: 0,
  ),
  Question(
    text: 'Яке слово робить змінну незмінною після першого присвоєння?',
    options: ['var', 'dynamic', 'late', 'final'],
    correct: 3,
  ),
  Question(
    text: 'Який віджет розташовує елементи вертикально?',
    options: ['Row', 'Column', 'Stack', 'Center'],
    correct: 1,
  ),
  Question(
    text: 'Що повертає функція з async?',
    options: ['Future', 'Stream', 'List'],
    correct: 0,
  ),
  Question(
    text: 'Який клас сповіщає слухачів про зміни?',
    options: ['Navigator', 'Scaffold', 'ChangeNotifier', 'Padding'],
    correct: 2,
  ),
  Question(
    text: 'Яка команда запускає Flutter застосунок?',
    options: ['flutter doctor', 'flutter run', 'flutter clean'],
    correct: 1,
  ),
];
