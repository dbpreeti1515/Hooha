import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../controller/chat_controller.dart';
import '../widgets/chat_list.dart';
import '../widgets/chat_tabs.dart';
import '../widgets/your_matches_list.dart';

class ChatScreen extends StatefulWidget {
  ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatController chatController = Get.put(ChatController());

  final ChatDetailController chatDetailController =
      Get.put(ChatDetailController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    chatController.getMatchedProfiles();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;


    // trigger initial load (it's fine here, but you can move to controller init if preferred)
    chatController.getMatchedProfiles();

    return Scaffold(
      backgroundColor: const Color(0xFF0E0828),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          await chatController.getMatchedProfiles();
        },
        child: Obx(() {
          if (chatController.matchedProfiles.value == null) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              children: [
                SizedBox(height: height * 0.35),
                Center(child: CircularProgressIndicator()),
                SizedBox(height: height * 0.35),
              ],
            );
          }

          final matches =
              chatController.matchedProfiles.value?.matches ?? <dynamic>[];
          final chats =
              chatController.matchedProfiles.value?.chats ?? <dynamic>[];

          const double estimatedChatItemHeight = 84.0;
          final double chatListHeight = chats.isEmpty
              ? height * 0.4
              : min(height * 0.75, chats.length * estimatedChatItemHeight + 16);

          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            children: [
              SizedBox(height: height * 0.067),

              // Title
              MySFText(
                text: "Chats",
                color: Colors.white,
                fontSize: height * 0.035,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: height * 0.02),

              // Tabs
              ChatTabs(width: width, height: height),
              SizedBox(height: height * 0.02),

              MySFText(
                text: "Your matches",
                color: Colors.white,
                fontSize: width * 0.05,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: height * 0.015),

              if (matches.isEmpty) ...[
                SizedBox(
                  height: height * 0.15,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("😔", style: TextStyle(fontSize: width * 0.13)),
                        SizedBox(height: height * 0.01),
                        MySFText(
                          text:
                              "No matches found!\nTry exploring and connecting.",
                          color: Colors.white,
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                SizedBox(
                  height: min(height * 0.23, matches.length * 84.0 + 12),
                  child: YourMatchesList(
                    controller: chatController,
                    height: height,
                    width: width,
                  ),
                ),
                SizedBox(height: height * 0.025),
              ],

              MySFText(
                text: "Chats",
                color: Colors.white,
                fontSize: width * 0.05,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: height * 0.01),

              if (chats.isEmpty) ...[
                SizedBox(
                  height: height * 0.4,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline,
                            color: Colors.white, size: width * 0.15),
                        SizedBox(height: height * 0.02),
                        MySFText(
                          text: "No chats found!\nSay hi and make new friends!",
                          color: Colors.white,
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                SizedBox(
                  height: chatListHeight,
                  child: ChatList(
                    controller: chatController,
                    width: width,
                    height: height,
                    isCallLog: chatController.selectedTab.value == 1,
                  ),
                ),
              ],
              SizedBox(height: 24),
            ],
          );
        }),
      ),
    );


//     return Scaffold(
//         backgroundColor: const Color(0xFF0E0828),
//         body: Obx(
//           () {
//             return Padding(
//               padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(height: height * 0.067),
//                   MySFText(
//                     text: "Chats",
//                     color: Colors.white,
//                     fontSize: height * 0.035,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   SizedBox(height: height * 0.02),
//                   ChatTabs(width: width, height: height),
//                   SizedBox(height: height * 0.02),
//                   MySFText(
//                     text: "Your matches",
//                     color: Colors.white,
//                     fontSize: width * 0.05,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   SizedBox(height: height * 0.015),
//                   if (chatController.matchedProfiles.value?.matches == null ||
//                       chatController
//                           .matchedProfiles.value!.matches!.isEmpty) ...{
//                     Container(
//                       height: height * 0.15,
//                       width: double.infinity,
//                       child: Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             // Improved animated sad face: bounce + fade
//                             TweenAnimationBuilder<double>(
//                               tween: Tween(begin: 0, end: 1),
//                               duration: const Duration(seconds: 1),
//                               curve: Curves.easeInOut,
//                               builder: (context, value, child) {
//                                 return Opacity(
//                                   opacity: value,
//                                   child: Transform.translate(
//                                     offset: Offset(0, -10 * value),
//                                     child: Transform.scale(
//                                       scale: 1 + 0.1 * value,
//                                       child: Text(
//                                         "😔",
//                                         style:
//                                             TextStyle(fontSize: width * 0.13),
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               },
//                               onEnd: () {},
//                             ),
//                             SizedBox(height: height * 0.01),
//                             MySFText(
//                               text:
//                                   "No matches found!\nTry exploring and connecting.",
//                               color: Colors.white,
//                               fontSize: width * 0.04,
//                               fontWeight: FontWeight.w400,
//                               textAlign: TextAlign.center,
//                             ),
//                           ],
//                         ),
//                       ),
//                     )
//                   } else ...{
//                     // Show the list of matches
//                     YourMatchesList(
//                         controller: chatController,
//                         height: height,
//                         width: width),
//                     SizedBox(height: height * 0.025),
//                   },
//                   MySFText(
//                     text: "Chats",
//                     color: Colors.white,
//                     fontSize: width * 0.05,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   SizedBox(height: height * 0.01),
//                   if (chatController.matchedProfiles.value?.chats == null ||
//                       chatController.matchedProfiles.value!.chats!.isEmpty) ...{
//                     Container(
//                       height: height * 0.4,
//                       width: double.infinity,
//                       child: Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             // Improved animated chat bubble: bounce + color fade
//                             TweenAnimationBuilder<double>(
//                               tween: Tween(begin: 0, end: 1),
//                               duration: const Duration(seconds: 1),
//                               curve: Curves.easeInOut,
//                               builder: (context, value, child) {
//                                 return Opacity(
//                                   opacity: value,
//                                   child: Transform.translate(
//                                     offset: Offset(0, -10 * value),
//                                     child: Transform.scale(
//                                       scale: 1 + 0.1 * value,
//                                       child: Icon(
//                                         Icons.chat_bubble_outline,
//                                         color: Color.lerp(Colors.white,
//                                             Colors.blueAccent, value),
//                                         size: width * 0.15,
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               },
//                               onEnd: () {},
//                             ),
//                             SizedBox(height: height * 0.02),
//                             MySFText(
//                               text:
//                                   "No chats found!\nSay hi and make new friends!",
//                               color: Colors.white,
//                               fontSize: width * 0.04,
//                               fontWeight: FontWeight.w400,
//                               textAlign: TextAlign.center,
//                             ),
//                           ],
//                         ),
//                       ),
//                     )
//                   } else ...{
//                     Obx(() {
//                       final isCall = chatController.selectedTab.value == 1;
//                       return Expanded(
//                         child: ChatList(
//                           controller: chatController,
//                           width: width,
//                           height: height,
//                           isCallLog: isCall,
//                         ),
//                       );
//                     })
//                   },
//                 ],
//               ),
//             );
//           },
//         )); 
  }
}
