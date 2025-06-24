import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../home/model/dummy_user.dart';
import '../controller/chat_controller.dart';

class ChatList extends StatelessWidget {
  final HomeController controller;
  final double height;
  final double width;
  final bool isCallLog;

  const ChatList({
    super.key,
    required this.controller,
    required this.width,
    required this.height,
    required this.isCallLog,
  });

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();
    final items =
        isCallLog ? chatController.callLogs : chatController.chatMessages;

    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const Divider(color: Colors.white12),
      itemBuilder: (context, index) {
        final userData = controller.users[index];
        final item = items[index];
        final DummyUser user = item['user'];

        final iconData = isCallLog
            ? item['type'] == 'missed'
                ? Icons.call_missed
                : item['type'] == 'disconnected'
                    ? Icons.call_end
                    : Icons.call_made
            : null;

        final iconColor = item['type'] == 'missed'
            ? Colors.red
            : item['type'] == 'disconnected'
                ? Colors.orange
                : Colors.green;

        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            radius: width * 0.07,
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(1.0),
              child: CircleAvatar(
                radius: width * 0.068,
                backgroundImage: AssetImage(userData.image),
              ),
            ),
          ),
          title: Text(
            user.name,
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Row(
            children: [
              if (isCallLog)
                Icon(iconData, color: iconColor, size: width * 0.04),
              if (isCallLog) const SizedBox(width: 6),
              SizedBox(
                width: width * 0.47,
                child: MySFText(
                  text: item['message'],
                  color: Colors.white70,
                  fontSize: width * 0.03,
                ),
              ),
            ],
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item['time'],
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: width * 0.028,
                ),
              ),
              if (index == 0)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  height: 18,
                  width: 18,
                  decoration: BoxDecoration(
                    color: const Color(0xFF04B2F8),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      "2",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
