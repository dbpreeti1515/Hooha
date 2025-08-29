import 'dart:developer';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

import '../../main.dart';
import '../constants/zego_constant.dart';

class CallController extends GetxController {
  final CurrentUserController currentUserController = Get.find();

  String currentUserId = "";
  String currentUserName = "";
  RxBool isInitialized = false.obs;

  @override
  void onInit() {
    super.onInit();
    initZegoCallInvitationService();
  }

  /// Initialize Zego Call Invitation Service
  void initZegoCallInvitationService() {
    log("👀 CALL CONTROLLER -- STARTING INITIALIZATION OF Init Zego Call Invitation Service");
    print(
        "👀 CALL CONTROLLER -- STARTING INITIALIZATION OF Init Zego Call Invitation Service");

    currentUserId = currentUserController.userModel.value?.data?.userId ?? '';
    currentUserName = currentUserController.userModel.value?.data?.name ?? '';

    if (currentUserId.isEmpty) {
      print("❌ CALL CONTROLLER Cannot init Zego: userId is empty");
      log("❌ CALL CONTROLLER Cannot init Zego: userId is empty");
      return;
    }

    ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);

    ZegoUIKitPrebuiltCallInvitationService().init(
      appID: ZegoConfig.appId,
      appSign: ZegoConfig.appSign,
      userID: currentUserId,
      userName: currentUserName,
      plugins: [ZegoUIKitSignalingPlugin()],
      requireConfig: (ZegoCallInvitationData data) {
        final isVideo = data.type == ZegoCallInvitationType.videoCall;

        return isVideo
            ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
            : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
      },
    );

    isInitialized.value = true; // ✅ mark init complete
    print("✅ CALL CONTROLLER Zego Call Invitation Service initialized");
    log("✅ CALL CONTROLLER Zego Call Invitation Service initialized");
  }

  Future<void> callUser({
    required String targetUserId,
    required bool isVideo,
  }) async {
    if (!isInitialized.value) {
      log("⏳ Call service not ready yet");
      print("⏳ Call service not ready yet");
      Fluttertoast.showToast(msg: "Please wait, initializing call service...");
      return;
    } else {
      log("✅ Call service ready");
      print("✅ Call service ready");
      Fluttertoast.showToast(msg: "!!!!!!!");
    }

    await ZegoUIKitPrebuiltCallInvitationService().send(
      invitees: [ZegoCallUser(targetUserId, 'User_$targetUserId')],
      isVideoCall: isVideo,
      callID: "call_${currentUserId}_$targetUserId",
      notificationTitle: isVideo ? "Video Call" : "Voice Call",
      notificationMessage: "$currentUserName is calling you",
    );

    Fluttertoast.showToast(msg: "Call sent successfully");
  }
}
