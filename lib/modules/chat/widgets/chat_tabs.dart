import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../controller/chat_controller.dart';

class ChatTabs extends StatelessWidget {
  final double height;
  final double width;

  const ChatTabs({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();

    return Obx(() {
      final selected = chatController.selectedTab.value;
      return Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => chatController.switchTab(0),
              child: Container(
                height: height * 0.05,
                decoration: BoxDecoration(
                  color:  selected == 0 ? Color(0xFF04B2F8) : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFF04B2F8)),
                ),
                child: Center(
                  child: MySFText(
                    text: 'Messages',
                    color: selected == 0
                        ? Colors.white
                        : Color(0xFF04B2F8),
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: GestureDetector(
              onTap: () => chatController.switchTab(1),
              child: Container(
                height: height * 0.05,
                decoration: BoxDecoration(
                  color: selected == 1 ? Color(0xFF04B2F8) : Colors.transparent,
                  border: Border.all(
                    color: const Color(0xFF04B2F8),
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Center(
                  child: MySFText(
                    text: 'Call Logs',
                    color: selected == 1 ? Colors.white : Color(0xFF04B2F8),
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
