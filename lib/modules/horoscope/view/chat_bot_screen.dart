import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/horoscope/controllers/chat_bot_controller.dart';
import 'package:hooha/modules/horoscope/view/widgets/typing_loader.dart';
import 'package:hooha/utils/common/simple_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class ChatBotScreen extends StatelessWidget {
  ChatBotScreen({super.key});

  final ChatBotController chatController = Get.put(ChatBotController());
  final CurrentUserController currentUserController = Get.find();

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: SimpleAppbar(
        title: "Hooha Bot",
        profileIcon: SvgPicture.asset(AppSvg.aiBot),
        leadingIcon: Icon(
          Icons.arrow_back_ios_new,
          color: AppColors.white,
        ),
      ),
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Chat messages
          Expanded(
            child: Obx(() {
              final msgs = chatController.messages;
              final isLoading = chatController.isLoading.value;

              if (msgs.isNotEmpty) {
                return ListView.builder(
                  controller: chatController.scrollController,
                  itemCount: msgs.length + (isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (isLoading && index == msgs.length) {
                      return _typingBubble(width);
                    }

                    final msg = msgs[index];
                    final isUser = msg["role"] == "user";
                    return _chatBubble(msg["text"] ?? "", isUser, width);
                  },
                );
              } else {
                return _emptyState(width, height);
              }
            }),
          ),

          // 🔹 Predefined Prompts (quick replies)
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.04,
                vertical: width * 0.03,
              ),
              child: Obx(() {
                if (chatController.predefinedPrompts.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment : WrapAlignment.end,
                  children: chatController.predefinedPrompts.map((prompt) {
                    return GestureDetector(
                      onTap: () => chatController.handlePromptTap(prompt),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: width * 0.025,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.chatBlueGrey,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: MySFText(text: prompt , color: AppColors.primary,)
                      ),
                    );
                  }).toList(),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chatBubble(String text, bool isUser, double width) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width * 0.9),
        child: Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
          decoration: BoxDecoration(
            color: isUser ? AppColors.primary : AppColors.pink,
            borderRadius: BorderRadius.only(
              topLeft: isUser ? Radius.circular(width * .04) : Radius.zero,
              topRight: Radius.circular(width * .04),
              bottomLeft: Radius.circular(width * .04),
              bottomRight: isUser ? Radius.zero : Radius.circular(width * .04),
            ),
          ),
          child: MySFText(
            text: text,
            color: AppColors.white,
            maxLines: 10,
          ),
        ),
      ),
    );
  }

  Widget _typingBubble(double width) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
        decoration: BoxDecoration(
          color: AppColors.pink,
          borderRadius: BorderRadius.circular(width * .04),
        ),
        child: TypingIndicator(
          dotColor: AppColors.chatBlueGrey,
          dotSize: 10,
          dotCount: 3,
          duration: const Duration(milliseconds: 400),
        ),
      ),
    );
  }

  Widget _emptyState(double width, double height) {
    return SizedBox(
      height: height * 0.4,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_bubble_outline,
                color: AppColors.white, size: width * 0.15),
            SizedBox(height: height * 0.02),
            MySFText(
              text:
                  "No chats found!\nSay hi and ask something about your horoscope!",
              color: AppColors.white,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
