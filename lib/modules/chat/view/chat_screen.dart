import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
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
            final calls =
                  callController.callLogValue.value?.data ?? <dynamic>[];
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

//                         MySFText(
//                           text: "Your matches",
//                           color: AppColors.white,
//                           fontSize: width * 0.05,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         SizedBox(height: height * 0.015),
//                         if (matches.isEmpty)
//                           SizedBox(
//                             height: height * 0.15,
//                             child: Center(
//                               child: MySFText(
//                                 text: "No matches found!",
//                                 color: AppColors.white,
//                                 fontSize: width * 0.04,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           )
//                         else
//                           YourMatchesList(
//                             controller: chatController,
//                             height: height,
//                             width: width,
//                           ),
//                         SizedBox(height: height * 0.02),
//                         MySFText(
//                           text: "Chats",
//                           color: AppColors.white,
//                           fontSize: width * 0.05,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         SizedBox(height: height * 0.01),
//                         if (chats.isEmpty)
//                           SizedBox(
//                             height: height * 0.4,
//                             child: Center(
//                               child: MySFText(
//                                 text: "No Chats found!", color: AppColors.white,fontSize: AppSizer.fontSize18,),
//                             ),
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
                        if (calls.isEmpty)
                          SizedBox(
                            height: height * 0.4,
                            child:  Center(
                              child: MySFText(
                                text: "No Calls found!", color: AppColors.white, fontSize: AppSizer.fontSize18,),
                            ),
                          )
                        else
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
