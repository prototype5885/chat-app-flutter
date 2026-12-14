import 'package:chat_app_flutter/features/shared/divider_wrapper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';

class Titlebar extends StatefulWidget {
  const Titlebar({super.key});

  @override
  State<Titlebar> createState() => _TitlebarState();
}

class _TitlebarState extends State<Titlebar> {
  late final Window _window;

  @override
  void initState() {
    super.initState();

    _window = WindowManager.instance.getCurrent()!;
    _window.titleBarStyle = TitleBarStyle.hidden;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    const double iconSize = 16;

    return DragToMoveArea(
      child: Material(
        color: colorScheme.surfaceContainerLowest,
        child: SizedBox(
          height: 32,
          child: Stack(
            children: [
              // apply the divider line
              Row(
                children: [
                  const SizedBox(width: 72),
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: dividerX(),
                    ),
                  ),
                ],
              ),

              // window title
              const Center(child: Text('Chat App')),

              // buttons to minimize, maximize, exit
              Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: _window.minimize,
                      icon: const Icon(Icons.remove_outlined, size: iconSize),
                    ),
                    IconButton(
                      onPressed: () => _window.isMaximized
                          ? _window.unmaximize()
                          : _window.maximize(),
                      icon: const Icon(Icons.square_outlined, size: iconSize),
                    ),
                    IconButton(
                      onPressed: _window.close,
                      icon: const Icon(Icons.close_outlined, size: iconSize),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
