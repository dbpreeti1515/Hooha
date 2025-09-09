import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/horoscope/controllers/chat_bot_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_svg.dart';

class ChatBotScreen extends StatelessWidget {
  ChatBotScreen({super.key});

  final ChatBotController chatController = Get.put(ChatBotController());

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CustomAppBar(title: 'Ai Bot', context: context, isBackIcon: true),
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Chat messages
          Expanded(
            child: Obx(() {
              final msgs = chatController.messages;
              return ListView.builder(
                itemCount: msgs.length,
                itemBuilder: (context, index) {
                  final msg = msgs[index];
                  final isUser = msg["role"] == "user";
                  return Align(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      padding: EdgeInsets.all(12),
                      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      decoration: BoxDecoration(
                        color: isUser ? Colors.blue : Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        msg["text"] ?? "",
                        style: TextStyle(
                          color: isUser ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),

          // Input field
          // Row(
          //   children: [
          //     Expanded(
          //       child: TextField(
          //         controller: chatController.textController,
          //         decoration: InputDecoration(
          //           hintText: "Type a message...",
          //           border: OutlineInputBorder(),
          //         ),
          //       ),
          //     ),
          //     IconButton(
          //       icon: Icon(Icons.send),
          //       onPressed: () {
          // chatController
          //     .sendMessage(chatController.textController.text);
          // chatController.textController.clear();
          //       },
          //     ),
          //   ],
          // )
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              // borderRadius: BorderRadius.circular(40),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  height: width * .20,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2), // glass effect
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.011,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: width * 0.04),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(width * 0.09),
                            border: Border.all(
                              width: width * .0002,
                              color: AppColors.secondary,
                            ),
                          ),
                          child: TextField(
                            controller:
                                chatController.textController, // 👈 added

                            style: TextStyle(
                              fontSize: width * 0.035,
                              color: AppColors.secondary,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Start typing...',
                              border: InputBorder.none,
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  chatController.sendMessage(
                                      chatController.textController.text);
                                  chatController.textController.clear();
                                },
                                child: SvgPicture.asset(
                                  AppSvg.sendMessageIcon,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                              suffixIconConstraints: BoxConstraints(
                                minHeight: width * 0.035,
                                minWidth: width * 0.035,
                              ),
                              hintStyle: TextStyle(
                                color: AppColors.secondary,
                                fontSize: width * 0.035,
                              ),
                            ),
                            cursorColor: AppColors.darkgrey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
