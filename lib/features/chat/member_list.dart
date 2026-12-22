import 'dart:developer';

import 'package:chat_app_flutter/features/shared/middle_click_scroll.dart';
import 'package:chat_app_flutter/features/chat/user_card.dart';
import 'package:chat_app_flutter/services/dio_client.dart';
import 'package:chat_app_flutter/services/schemas.dart';
import 'package:chat_app_flutter/features/shared/context_menu.dart';
import 'package:chat_app_flutter/services/snowflake_id.dart';
import 'package:material_ui/material_ui.dart';

class MemberList extends StatefulWidget {
  const MemberList({super.key, required this.isDemo, required this.serverId});
  final bool isDemo;
  final SnowflakeId serverId;

  @override
  State<MemberList> createState() => _MemberListState();
}

class _MemberListState extends State<MemberList> {
  final ScrollController scrollController = ScrollController();
  late Future<void> _memberListLoaded;
  late List<UserSchema> _memberList = [];

  @override
  void initState() {
    _memberListLoaded = _fetchMembers();
    super.initState();
  }

  @override
  void dispose() {
    log('Disposed member_list of server ID ${widget.serverId}');
    scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchMembers() async {
    if (!widget.isDemo) {
      try {
        final response = await dio.get(
          '/api/v1/server/${widget.serverId}/members',
        );
        setState(() {
          _memberList = UserSchema.fromJsonList(response.data);
        });
      } on Exception catch (e) {
        // TODO
      }
    } else {
      // TODO demo
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 265,
      child: FutureBuilder(
        future: _memberListLoaded,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            final error = snapshot.error;
            return Text(error.toString());
          }

          return MiddleClickScroll(
            controller: scrollController,
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context)
                  .copyWith(scrollbars: false),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: _memberList.length,
                  itemBuilder: (context, index) {
                    final user = _memberList[index];
                    return CtxMenu(
                      buttons: _contextMenuButtons(user),
                      builder: (context, controller, child) {
                        final userCard = UserCard(
                          key: ValueKey(user.id),
                          user: user,
                          onClicked: (id) => {},
                        );

                        // only add opacity if user specially has online set to false
                        if (user.online != null && !user.online!) {
                          return Opacity(opacity: 0.3, child: userCard);
                        } else {
                          return userCard;
                        }
                      },
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _contextMenuButtons(UserSchema u) {
    return [];
  }
}
