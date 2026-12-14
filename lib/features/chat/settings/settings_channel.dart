import 'package:material_ui/material_ui.dart';

class SettingsChannel extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Channel Settings')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: colorScheme.surfaceContainerLowest),
        child: Center(child: Text('Channel Settings')),
      ),
    );
  }
}
