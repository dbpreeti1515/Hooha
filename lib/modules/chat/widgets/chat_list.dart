import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../home/model/dummy_user.dart';
import '../controller/chat_controller.dart';

class ChatList extends StatelessWidget {
  final ChatController controller;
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

    return ListView.separated(
      itemCount: controller.matchedProfiles.value!.chats!.length,
      separatorBuilder: (_, __) => const Divider(color: Colors.white12),
      itemBuilder: (context, index) {
        final userData = controller.matchedProfiles.value!.chats?[index];

        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            radius: width * 0.07,
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(1.0),
              child: CircleAvatar(
                radius: width * 0.068,
                backgroundImage: NetworkImage(userData?.image ?? ''),
              ),
            ),
          ),
          title: Text(
            userData?.name ?? '',
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
            ),
          ),
          // subtitle: Row(
          //   children: [
          //     if (isCallLog)
          //       Icon(iconData, color: iconColor, size: width * 0.04),
          //     if (isCallLog) const SizedBox(width: 6),
          //     SizedBox(
          //       width: width * 0.47,
          //       child: MySFText(
          //         text: item['message'],
          //         color: Colors.white70,
          //         fontSize: width * 0.03,
          //       ),
          //     ),
          //   ],
          // ),

          // trailing: Column(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Text(
          //       item['time'],
          //       style: TextStyle(
          //         color: Colors.white54,
          //         fontSize: width * 0.028,
          //       ),
          //     ),
          //     if (index == 0)
          //       Container(
          //         margin: const EdgeInsets.only(top: 4),
          //         height: 18,
          //         width: 18,
          //         decoration: BoxDecoration(
          //           color: const Color(0xFF04B2F8),
          //           shape: BoxShape.circle,
          //         ),
          //         child: Center(
          //           child: Text(
          //             "2",
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontSize: 10,
          //               fontWeight: FontWeight.bold,
          //             ),
          //           ),
          //         ),
          //       ),
          //   ],
          // ),
        );
      },
    );
  }
}
