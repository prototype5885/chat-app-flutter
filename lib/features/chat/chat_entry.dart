import 'dart:async';
import 'dart:developer';

import 'package:chat_app_flutter/features/chat/chat_main.dart';
import 'package:chat_app_flutter/l10n/app_localizations.dart';
import 'package:chat_app_flutter/services/session.dart';
import 'package:chat_app_flutter/services/snowflake_id.dart';
import 'package:chat_app_flutter/services/states.dart' as state;
import 'package:material_ui/material_ui.dart';

class ChatEntry extends StatefulWidget {
  const ChatEntry({super.key, required this.isDemo});
  final bool isDemo;

  @override
  ChatEntryState createState() => ChatEntryState();
}

class ChatEntryState extends State<ChatEntry> {
  var userId = SnowflakeId.fromInt(0);
  var sessionId = SnowflakeId.fromInt(0);

  String sseErrorMsg = "";

  @override
  void initState() {
    if (!widget.isDemo) {
      _startSession();
    } else {
      userId = SnowflakeId.fromInt(1);
      sessionId = SnowflakeId.fromInt(1);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      state.mobile.value = MediaQuery.of(context).size.width < 600;
      if (!widget.isDemo) {
        events.on('user_id', (String msg) {
          setState(() {
            userId = SnowflakeId.fromString(msg);
          });
          log('User ID has been set to: $userId');
        });

        events.on('session_id', (String msg) {
          setState(() {
            sessionId = SnowflakeId.fromString(msg);
          });
          log('Session ID has been set to: $sessionId');
        });
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _startSession() async {
    log('Attempting to connect to session...');
    try {
      await connectSSE();
    } catch (e) {
      if (userId != SnowflakeId.fromInt(0) ||
          sessionId != SnowflakeId.fromInt(0)) {
        setState(() {
          userId = SnowflakeId.fromInt(0);
          sessionId = SnowflakeId.fromInt(0);
        });
      }

      sseErrorMsg = e.toString();
      await Future.delayed(const Duration(seconds: 5));
      sseErrorMsg = "";
      await _startSession();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return SafeArea(
      child: Scaffold(
        body:
            (userId == SnowflakeId.fromInt(0) &&
                sessionId == SnowflakeId.fromInt(0))
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(loc.requestingSession),
                    const SizedBox(height: 16),
                    Text(sseErrorMsg),
                  ],
                ),
              )
            : Chat(isDemo: widget.isDemo, userId: userId, sessionId: sessionId),
      ),
    );
  }
}
