import 'package:material_ui/material_ui.dart';

class Settings extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: colorScheme.surfaceContainerLowest),
        child: Center(
          child: ElevatedButton(onPressed: () {}, child: Text('Back')),
        ),
      ),
    );
  }
}
