import 'dart:ui';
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
                  itemCount:
                      msgs.length + (isLoading ? 1 : 0), // add 1 if loading
                  itemBuilder: (context, index) {
                    if (isLoading && index == msgs.length) {
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          margin:
                              EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                          decoration: BoxDecoration(
                            color: AppColors.pink,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(width * .0),
                                topRight: Radius.circular(width * .04),
                                bottomLeft: Radius.circular(width * .04),
                                bottomRight: Radius.circular(width * .04)),
                          ),
                          child: TypingIndicator(
                            dotColor: AppColors.chatBlueGrey,
                            dotSize: 10,
                            dotCount: 3,
                            duration: Duration(milliseconds: 400),
                          ),
                        ),
                      );
                    }

                    // ✅ Normal message
                    final msg = msgs[index];
                    final isUser = msg["role"] == "user";
                    return Align(
                      alignment:
                          isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: width * 0.9,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 15),
                          decoration: BoxDecoration(
                            color: isUser ? AppColors.primary : AppColors.pink,
                            borderRadius: BorderRadius.only(
                                topLeft: isUser
                                    ? Radius.circular(width * .04)
                                    : Radius.circular(width * .0),
                                topRight: Radius.circular(width * .04),
                                bottomLeft: Radius.circular(width * .04),
                                bottomRight: isUser
                                    ? Radius.circular(width * .0)
                                    : Radius.circular(width * .04)),
                          ),
                          child: MySFText(
                            text: msg["text"] ?? "",
                            color: AppColors.white,
                            maxLines: 10,
                          ),
                        ),
                      ),
                    );
                  },
                );
              } else {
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
            }),
          ),

          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: chatController.predefinedPrompts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final prompt = chatController.predefinedPrompts[index];
                return GestureDetector(
                  onTap: () => chatController.sendMessage(prompt),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey.shade800,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      prompt,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          // Align(
          //   alignment: Alignment.bottomCenter,
          //   child: ClipRRect(
          //     // borderRadius: BorderRadius.circular(40),
          //     child: BackdropFilter(
          //       filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          //       child: Container(
          //         height: width * .20,
          //         decoration: BoxDecoration(
          //           color: AppColors.white.withAlpha((0.2 * 255).round()),
          //         ),
          //         padding: EdgeInsets.symmetric(
          //           horizontal: width * 0.04,
          //           vertical: height * 0.011,
          //         ),
          //         child: Row(
          //           children: [
          //             Expanded(
          //               child: Container(
          //                 padding:
          //                     EdgeInsets.symmetric(horizontal: width * 0.04),
          //                 decoration: BoxDecoration(
          //                   color: AppColors.white,
          //                   borderRadius: BorderRadius.circular(width * 0.09),
          //                   border: Border.all(
          //                     width: width * .0002,
          //                     color: AppColors.secondary,
          //                   ),
          //                 ),
          //                 child: TextField(
          //                   controller: chatController.textController,
          //                   style: TextStyle(
          //                     fontSize: width * 0.035,
          //                     color: AppColors.secondary,
          //                   ),
          //                   decoration: InputDecoration(
          //                     hintText: 'Start typing...',
          //                     border: InputBorder.none,
          //                     hintStyle: TextStyle(
          //                       color: AppColors.secondary,
          //                       fontSize: width * 0.035,
          //                     ),
          //                   ),
          //                   cursorColor: AppColors.darkgrey,
          //                 ),
          //               ),
          //             ),
          //             SizedBox(width: width * 0.02),
          //             GestureDetector(
          //               onTap: () {
          //                 chatController
          //                     .sendMessage(chatController.textController.text);
          //                 chatController.textController.clear();
          //               },
          //               child: CircleAvatar(
          //                 radius: width * 0.07,
          //                 backgroundColor: AppColors.offWhite,
          //                 child: SvgPicture.asset(
          //                   AppSvg.sendMessageIcon,
          //                   fit: BoxFit.scaleDown,
          //                   width: width * .15,
          //                 ),
          //               ),
          //             ),
          //           ],
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
