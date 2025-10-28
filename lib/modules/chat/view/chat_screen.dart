import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/customTexts/my_text.dart';
import 'package:lottie/lottie.dart';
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

class _ChatScreenState extends State<ChatScreen> with WidgetsBindingObserver {
  final ChatController chatController = Get.put(ChatController());
  final CallController callController = Get.put(CallController());
  final ChatDetailController chatDetailController =
      Get.put(ChatDetailController());
  final AppStatusController appStatusController = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    chatController.getMatchedProfiles();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // Refresh chat list when app becomes active (returning from chat detail)
    if (state == AppLifecycleState.resumed) {
      chatController.getMatchedProfiles();
    }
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

            // Show loading indicator when controller is loading
            if (chatController.isLoading.value) {
              return Expanded(
                child: Center(
                  child: Lottie.asset(
                    "assets/lottie/wave_loader.json",
                    height: height * 0.1,
                  ),

                  //  CircularProgressIndicator(
                  //   color: AppColors.primary,
                  //   strokeWidth: 3.0,
                  // ),
                ),
              );
            }

            if (chatController.selectedTab.value == 0) {
              final matches =
                  chatController.matchedProfiles.value?.matches ?? <dynamic>[];
              final chats =
                  chatController.matchedProfiles.value?.chats ?? <dynamic>[];

              if (matches.isEmpty && chats.isEmpty) {
                return Expanded(
                  child: SizedBox(  
                    width: width,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Lottie.asset("assets/lottie/no_chats.json", height: height * 0.3),
                        MyHeadingText(
                          text: "No chats found!",
                          fontSize: 14,
                        ),
                      ],
                    ),
                  ),
                );
              }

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
                          // if (chats.isEmpty)
                          //   SizedBox(
                          //     height: height * 0.5,
                          //     child: Center(
                          //       child: MySFText( text: "No chats found!" , color: AppColors.white, fontSize: AppSizer.fontSize18,),
                          //     ),
                          //   )
                          // else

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
                          // if (matches.isEmpty)
                          //   SizedBox(
                          //     height: height * 0.15,
                          //     child: Center(
                          //       child: MySFText(
                          //         text: "No matches found!",
                          //         color: AppColors.white,
                          //         fontSize: AppSizer.fontSize12,
                          //       ),
                          //     ),
                          //   )
                          // else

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
                          // if (chats.isEmpty)
                          //   SizedBox(
                          //     height: height * 0.35,
                          //     child: Center(
                          //       child: Column(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Text("🕵️‍♂️",
                          //               style:
                          //                   TextStyle(fontSize: width * 0.18)),
                          //           SizedBox(height: height * 0.02),
                          //           MySFText(
                          //             text: 'No Chats found',
                          //             color: Colors.white,
                          //             fontSize: AppSizer.fontSize18,
                          //             textAlign: TextAlign.center,
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   )
                          // else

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
                          Expanded(
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("🕵️‍♂️",
                                      style: TextStyle(fontSize: width * 0.18)),
                                  SizedBox(height: height * 0.02),
                                  MyHeadingText(
                                    text: 'No Call Logs found',
                                    color: Colors.white,
                                    fontSize: AppSizer.fontSize18,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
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
