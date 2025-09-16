import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../forDeployment/app_controller/app_status_controller.dart';
import '../controller/chat_controller.dart';
import '../widgets/chat_list.dart';
import '../widgets/chat_tabs.dart';
import '../widgets/your_matches_list.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatController chatController = Get.put(ChatController());
  final CallController callController = Get.put(CallController());
  final ChatDetailController chatDetailController =
      Get.put(ChatDetailController());
  final AppStatusController appStatusController = Get.find();

  @override
  void initState() {
    super.initState();
    chatController.getMatchedProfiles();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final appStatus = appStatusController.appStatus.value?.data?.appStatus;
    return Scaffold(
      backgroundColor: AppColors.background, //Color(0xFF0E0828),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.067),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: MySFText(
              text: "Chats",
              color: AppColors.white,
              fontSize: height * 0.035,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: height * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: ChatTabs(width: width, height: height),
          ),
          SizedBox(height: height * 0.02),
          Obx(() {
            if (chatController.selectedTab.value == 0) {
              // ---------------------------
              // Messages Tab
              // ---------------------------
              if (chatController.matchedProfiles.value == null) {
                return Center(child: CircularProgressIndicator());
              }

              final matches =
                  chatController.matchedProfiles.value?.matches ?? <dynamic>[];
              final chats =
                  chatController.matchedProfiles.value?.chats ?? <dynamic>[];

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async {
                      await chatController.getMatchedProfiles();
                      await callController.getCallLog();
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (appStatus == true) ...[
                          //SizedBox(height: height * 0.02),
                          MySFText(
                            text: "Chats",
                            color: AppColors.white,
                            fontSize: width * 0.05,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.01),
                          if (chats.isEmpty)
                            SizedBox(
                              height: height * 0.4,
                              child: Center(
                                child: Text("No chats found!"),
                              ),
                            )
                          else
                            Expanded(
                              child: ChatList(
                                controller: chatController,
                                width: width,
                                height: height,
                              ),
                            ),
                        ] else ...[
                          MySFText(
                            text: "Your matches",
                            color: AppColors.white,
                            fontSize: width * 0.05,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.015),
                          if (matches.isEmpty)
                            SizedBox(
                              height: height * 0.15,
                              child: Center(
                                child: Text("No matches found!"),
                              ),
                            )
                          else
                            YourMatchesList(
                              controller: chatController,
                              height: height,
                              width: width,
                            ),
                          SizedBox(height: height * 0.02),
                          MySFText(
                            text: "Chats",
                            color: AppColors.white,
                            fontSize: width * 0.05,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.01),
                          if (chats.isEmpty)
                            SizedBox(
                              height: height * 0.4,
                              child: Center(
                                child: Text("No chats found!"),
                              ),
                            )
                          else
                            Expanded(
                              child: ChatList(
                                controller: chatController,
                                width: width,
                                height: height,
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            } else {
              // ---------------------------
              // Call Logs Tab
              // ---------------------------
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async {
                      await chatController.getMatchedProfiles();
                      await callController.getCallLog();
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MySFText(
                          text: "Calls",
                          color: AppColors.white,
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: height * 0.015),
                        // if (calls.isEmpty)
                        //   SizedBox(
                        //     height: height * 0.4,
                        //     child: Center(
                        //       child: Text("No calls found!"),
                        //     ),
                        //   )
                        // else
                        Expanded(
                          child: CallLogsTile(
                            controller: callController,
                            width: width,
                            height: height,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}

// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';
// import '../controller/chat_controller.dart';
// import '../widgets/chat_list.dart';
// import '../widgets/chat_tabs.dart';
// import '../widgets/your_matches_list.dart';

// class ChatScreen extends StatefulWidget {
//   ChatScreen({super.key});

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   final ChatController chatController = Get.put(ChatController());

//   final ChatDetailController chatDetailController =
//       Get.put(ChatDetailController());

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     chatController.getMatchedProfiles();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;

//     // trigger initial load (it's fine here, but you can move to controller init if preferred)
//     chatController.getMatchedProfiles();

//     return Scaffold(
//       backgroundColor: const Color(0xFF0E0828),
//       body: RefreshIndicator(
//         color: AppColors.primary,
//         onRefresh: () async {
//           await chatController.getMatchedProfiles();
//         },
//         child: Obx(() {
//           if (chatController.matchedProfiles.value == null) {
//             return ListView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//               children: [
//                 SizedBox(height: height * 0.35),
//                 Center(child: CircularProgressIndicator()),
//                 SizedBox(height: height * 0.35),
//               ],
//             );
//           }

//           final matches =
//               chatController.matchedProfiles.value?.matches ?? <dynamic>[];
//           final chats =
//               chatController.matchedProfiles.value?.chats ?? <dynamic>[];

//           const double estimatedChatItemHeight = 84.0;
//           final double chatListHeight = chats.isEmpty
//               ? height * 0.4
//               : min(height * 0.75, chats.length * estimatedChatItemHeight + 16);

//           return ListView(
//             physics: const AlwaysScrollableScrollPhysics(),
//             padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//             children: [
//               SizedBox(height: height * 0.067),

//               // Title
//               MySFText(
//                 text: "Chats",
//                 color: Colors.white,
//                 fontSize: height * 0.035,
//                 fontWeight: FontWeight.bold,
//               ),
//               SizedBox(height: height * 0.02),

//               // Tabs
//               ChatTabs(width: width, height: height),
//               SizedBox(height: height * 0.02),

//               MySFText(
//                 text: "Your matches",
//                 color: Colors.white,
//                 fontSize: width * 0.05,
//                 fontWeight: FontWeight.w500,
//               ),
//               SizedBox(height: height * 0.015),

//               if (matches.isEmpty) ...[
//                 SizedBox(
//                   height: height * 0.15,
//                   child: Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text("😔", style: TextStyle(fontSize: width * 0.13)),
//                         SizedBox(height: height * 0.01),
//                         MySFText(
//                           text:
//                               "No matches found!\nTry exploring and connecting.",
//                           color: Colors.white,
//                           fontSize: width * 0.04,
//                           fontWeight: FontWeight.w400,
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ] else ...[
//                 SizedBox(
//                   // height: min(height * 0.23, matches.length * 84.0 + 12),
//                   child: YourMatchesList(
//                     controller: chatController,
//                     height: height,
//                     width: width,
//                   ),
//                 ),
//               ],

//               MySFText(
//                 text: "Chats",
//                 color: Colors.white,
//                 fontSize: width * 0.05,
//                 fontWeight: FontWeight.w500,
//               ),
//               SizedBox(height: height * 0.01),

//               if (chats.isEmpty) ...[
//                 SizedBox(
//                   height: height * 0.4,
//                   child: Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.chat_bubble_outline,
//                             color: Colors.white, size: width * 0.15),
//                         SizedBox(height: height * 0.02),
//                         MySFText(
//                           text: "No chats found!\nSay hi and make new friends!",
//                           color: Colors.white,
//                           fontSize: width * 0.04,
//                           fontWeight: FontWeight.w400,
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ] else ...[
//                 SizedBox(
//                   height: chatListHeight,
//                   child: ChatList(
//                     controller: chatController,
//                     width: width,
//                     height: height,
//                     isCallLog: chatController.selectedTab.value == 1,
//                   ),
//                 ),
//               ],
//               SizedBox(height: 24),
//             ],
//           );
//         }),
//       ),
//     );
//   }
// }
