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
                    _windowButton(
                      _window.minimize,
                      Icons.remove_outlined,
                      null,
                    ),
                    _windowButton(
                      () => _window.isMaximized
                          ? _window.unmaximize()
                          : _window.maximize(),
                      Icons.square_outlined,
                      null,
                    ),
                    _windowButton(
                      _window.close,
                      Icons.close_outlined,
                      Colors.red,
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

  IconButton _windowButton(
    void Function()? onPressed,
    IconData ico,
    Color? hoverColor,
  ) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(ico, size: 16),
      hoverColor: hoverColor,
      style: IconButton.styleFrom(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      splashColor: Colors.transparent,
    );
  }
}
