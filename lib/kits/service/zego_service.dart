import 'dart:async';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../constants/zego_constant.dart';

class ZegoService {
  final CurrentUserController currentUserController = Get.find();

  /// Initialize Zego Call Invitation Service
  Future<void> initializeSession() async {
    try {
      final prefs = UserPreferences();
      final userId = await prefs.getUserId();
      if (userId == null || userId.isEmpty) {
        throw Exception("❌ User ID not found in storage");
      }

      // 1. Await population of userModel
      await currentUserController.getCurrentUser();

      // 2. Read from the reactive model
      final id = currentUserController.userModel.value?.data?.userId ?? '';
      final name = currentUserController.userModel.value?.data?.name ?? '';

      if (id.isEmpty || name.isEmpty) {
        throw Exception("❌ Missing user ID or name for Zego init");
      }

      // 3. Initialize Zego Call Service
      ZegoUIKitPrebuiltCallInvitationService().init(
        appID: ZegoConfig.appId,
        appSign: ZegoConfig.appSign,
        userID: userId,
        userName: name,
        invitationEvents: ZegoUIKitPrebuiltCallInvitationEvents(
          onIncomingCallCanceled: (callID, caller, customData) {
            print(
                "Incoming call canceled: callID: $callID, caller: $caller, customData: $customData");
          },
          onIncomingCallReceived:
              (callID, caller, callType, callees, customData) {
            print(
                "Incoming call received: callID: $callID, caller: $caller, callType: $callType, callees: $callees, customData: $customData");
            // Show incoming call screen
          },
          onIncomingCallAcceptButtonPressed: () {
            print("Accept button pressed");
          },
          onIncomingCallTimeout: (callID, caller) {
            print("Incoming call timeout: callID: $callID, caller: $caller");
          },
          onOutgoingCallAccepted: (callID, callee) {
            print("Outgoing call accepted: callID: $callID, callee: $callee");
          },
          onOutgoingCallDeclined: (callID, callee, customData) {
            print(
                "Outgoing call declined: callID: $callID, callee: $callee, customData: $customData");
          },
          onOutgoingCallCancelButtonPressed: () {
            print("Outgoing call cancel button pressed");
          },
          onOutgoingCallTimeout: (callID, callees, isVideoCall) {
            print(
                "Outgoing call timeout: callID: $callID, callees: $callees, isVideoCall: $isVideoCall");
          },
          onError: (p0) {
            print("Error: $p0");
          },
          onOutgoingCallSent: (callID, caller, callType, callees, customData) {
            print(
                "Outgoing call sent: callID: $callID, caller: $caller, callType: $callType, callees: $callees, customData: $customData");
          },
          onOutgoingCallRejectedCauseBusy: (callID, callee, customData) {
            print(
                "Outgoing call rejected cause busy: callID: $callID, callee: $callee, customData: $customData");
          },
          onIncomingCallDeclineButtonPressed: () {
            print("Decline button pressed");
          },
          onInvitationUserStateChanged: (p0) {
            print("Invitation user state changed: $p0");
          },
          onIncomingMissedCallDialBackFailed: () {
            print("Incoming missed call dial back failed");
          },
          onIncomingMissedCallClicked:
              (callID, caller, callType, callees, customData, defaultAction) {
            print(
                "Incoming missed call clicked: callID: $callID, caller: $caller, callType: $callType, callees: $callees, customData: $customData, defaultAction: $defaultAction");
            throw ("Incoming missed call clicked: callID: $callID, caller: $caller, callType: $callType, callees: $callees, customData: $customData, defaultAction: $defaultAction");
          },
        ),
        notificationConfig: ZegoCallInvitationNotificationConfig(),
        plugins: [ZegoUIKitSignalingPlugin()],
        config: ZegoCallInvitationConfig(
            canInvitingInCalling: true,
            missedCall: ZegoCallInvitationMissedCallConfig()),
        requireConfig: (data) {
          return data.type == ZegoCallInvitationType.videoCall
              ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
              : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
        },
      );

      print("✅ Zego Call Service initialized in UserSessionInitializer");
    } catch (e) {
      print("❌ Failed during session init: $e");
      Fluttertoast.showToast(msg: "User session failed");
    } finally {}
  }
}
