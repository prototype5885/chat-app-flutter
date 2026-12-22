import 'package:chat_app_flutter/features/chat/title_bar.dart';
import 'package:chat_app_flutter/features/home.dart';
import 'package:chat_app_flutter/services/dio_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:window_manager/window_manager.dart';

import 'dart:io' show Platform;

import 'l10n/app_localizations.dart';

void main() async {
  if (!kIsWeb) {
    // titlebar needs to be hidden here in main function
    // otherwise it will cry in terminal about exceptions
    WindowManager.instance.getCurrent()!.titleBarStyle = TitleBarStyle.hidden;
  }

  CachedNetworkImage.logLevel = CacheManagerLogLevel.debug;

  await setupCookieJar();
  await setupDioClient();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const useMaterial3 = true;
    const seedColor = Colors.blue;

    final lightTheme = ThemeData(
      useMaterial3: useMaterial3,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.light,
      ),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
    );

    // dark theme
    final darkColorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      surface: const Color.fromRGBO(51, 51, 57, 1),
      surfaceContainerLowest: const Color.fromRGBO(44, 45, 49, 1),
      primaryContainer: const Color.fromRGBO(89, 103, 239, 1),
      surfaceContainer: const Color.fromRGBO(58, 58, 64, 1),
      brightness: Brightness.dark,
    );

    final darkTooltipTheme = TooltipThemeData(
      decoration: BoxDecoration(
        color: darkColorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.15)),
      ),
      textStyle: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      preferBelow: false,
    );

    final darkTheme = ThemeData(
      useMaterial3: useMaterial3,
      colorScheme: darkColorScheme,
      tooltipTheme: darkTooltipTheme,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat App',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.dark,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      builder: (context, child) {
        // have to do 2 if checks because Platform.xxx can't be used on web
        return kIsWeb
            ? child!
            : Platform.isWindows || Platform.isLinux || Platform.isMacOS
            ? Column(
                children: [
                  const Titlebar(),
                  Expanded(child: child!),
                ],
              )
            : child!;
      },
      home: const Home(),
    );
  }
}
