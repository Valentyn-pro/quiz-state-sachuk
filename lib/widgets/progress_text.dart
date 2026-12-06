import 'package:material_ui/material_ui.dart';

class ProgressText extends StatelessWidget {
  final int current;
  final int total;

  const ProgressText({super.key, required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ProgressText');
    return Text('Питання $current з $total');
  }
}
