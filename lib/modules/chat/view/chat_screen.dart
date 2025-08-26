import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../home/controller/home_controller.dart';
import '../controller/chat_controller.dart';
import '../widgets/chat_list.dart';
import '../widgets/chat_tabs.dart';
import '../widgets/your_matches_list.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final HomeController controller = Get.put(HomeController());
  final ChatController chatController = Get.put(ChatController());
  final ChatDetailController chatDetailController =
      Get.put(ChatDetailController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    // var matches = chatController.matchedProfiles.value?.matches ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF0E0828),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.03),
            MySFText(
              text: "Chats",
              color: Colors.white,
              fontSize: height * 0.035,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: height * 0.02),
            ChatTabs(width: width, height: height),
            SizedBox(height: height * 0.02),
            MySFText(
              text: "Your matches",
              color: Colors.white,
              fontSize: width * 0.05,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: height * 0.015),
            YourMatchesList(
                controller: chatController, height: height, width: width),
            SizedBox(height: height * 0.025),
            MySFText(
              text: "Chats",
              color: Colors.white,
              fontSize: width * 0.05,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: height * 0.01),
            Obx(() {
              final isCall = chatController.selectedTab.value == 1;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    context.push(AppRoutes.CHAT_DETAIL_SCREEN);
                  },
                  child: ChatList(
                    controller: controller,
                    width: width,
                    height: height,
                    isCallLog: isCall,
                  ),
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}
