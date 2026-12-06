import 'package:material_ui/material_ui.dart';

class OptionTile extends StatelessWidget {
  final String text;
  final bool selected;
  final Color? color;
  final VoidCallback? onTap;

  const OptionTile({
    super.key,
    required this.text,
    required this.selected,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('build: OptionTile');
    return Card(
      color: color,
      child: ListTile(
        leading: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        ),
        title: Text(text),
        onTap: onTap,
      ),
    );
  }
}
