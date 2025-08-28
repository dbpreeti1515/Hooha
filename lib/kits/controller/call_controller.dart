import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

import '../constants/zego_constant.dart';

class CallController extends GetxController {

  final CurrentUserController currentUserController = Get.find();

  String currentUserId = "";
  String currentUserName = "";

  @override
  void onInit() {
    super.onInit();
    _initZegoCallInvitationService();
  }

  /// Initialize Zego Call Invitation Service
  void _initZegoCallInvitationService() {

    currentUserId = currentUserController.userModel.value?.data?.userId ?? '';
    currentUserName = currentUserController.userModel.value?.data?.name ?? '';

    ZegoUIKitPrebuiltCallInvitationService().init(
      appID: ZegoConfig.appId,
      appSign: ZegoConfig.appSign,
      userID: currentUserId,
      userName: currentUserName,
      plugins: [ZegoUIKitSignalingPlugin()],
      requireConfig: (ZegoCallInvitationData data) {
        final isVideo = data.type == ZegoCallInvitationType.videoCall;
        final isGroup = data.invitees.length > 1;

        if (isGroup) {
          return isVideo
              ? ZegoUIKitPrebuiltCallConfig.groupVideoCall()
              : ZegoUIKitPrebuiltCallConfig.groupVoiceCall();
        } else {
          return isVideo
              ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
              : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
        }
      },
    );
  }

  /// Send a call invitation to another user
  Future<void> callUser({
    required String targetUserId,
    required bool isVideo,
  }) async {
    await ZegoUIKitPrebuiltCallInvitationService().send(
      invitees: [
        ZegoCallUser(
          targetUserId,
          'User_$targetUserId',
        ),
      ],
      isVideoCall: isVideo,
      callID: "call_${currentUserId}_$targetUserId",
      notificationTitle: isVideo ? "Video Call" : "Voice Call",
      notificationMessage: "$currentUserName is calling you",
    );
  }
}
