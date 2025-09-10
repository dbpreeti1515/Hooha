import 'dart:async';
import 'dart:developer';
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

      await currentUserController.getCurrentUser();

      final id = currentUserController.userModel.value?.data?.userId ?? '';
      final name = currentUserController.userModel.value?.data?.name ?? '';

      if (id.isEmpty || name.isEmpty) {
        throw Exception("❌ Missing user ID or name for Zego init");
      }

      ZegoUIKitPrebuiltCallInvitationService().init(
        appID: ZegoConfig.appId,
        appSign: ZegoConfig.appSign,
        userID: userId,
        userName: name,
        invitationEvents: ZegoUIKitPrebuiltCallInvitationEvents(
          onIncomingCallCanceled: (callID, caller, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_canceled");
            log("📞 Incoming call canceled → $status");
          },
          onIncomingCallReceived:
              (callID, caller, callType, callees, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_received");
            log("📞 Incoming call received → $status");
          },
          onIncomingCallAcceptButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_accepted");
            log("📞 Accept button pressed → $status");
          },
          onIncomingCallTimeout: (callID, caller) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_timeout");
            log("📞 Incoming call timeout → $status");
          },
          onOutgoingCallAccepted: (callID, callee) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_accepted");
            log("📞 Outgoing call accepted → $status");
          },
          onOutgoingCallDeclined: (callID, callee, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_declined");
            log("📞 Outgoing call declined → $status");
          },
          onOutgoingCallCancelButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_canceled");
            log("📞 Outgoing call cancel button pressed → $status");
          },
          onOutgoingCallTimeout: (callID, callees, isVideoCall) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_timeout");
            log("📞 Outgoing call timeout → $status");
          },
          onError: (error) {
            final status = CallStatusMapper.mapZegoToApiStatus("error");
            log("❌ Error occurred → $status");
          },
          onOutgoingCallSent: (callID, caller, callType, callees, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_sent");
            log("📞 Outgoing call sent → $status");
          },
          onOutgoingCallRejectedCauseBusy: (callID, callee, customData) {
            final status = CallStatusMapper.mapZegoToApiStatus("rejected_busy");
            log("📞 Outgoing call rejected cause busy → $status");
          },
          onIncomingCallDeclineButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_declined");
            log("📞 Decline button pressed → $status");
          },
          onIncomingMissedCallDialBackFailed: () {
            final status = CallStatusMapper.mapZegoToApiStatus(
                "missed_call_dialback_failed");
            log("📞 Missed call dial back failed → $status");
          },
          onIncomingMissedCallClicked:
              (callID, caller, callType, callees, customData, defaultAction) {
            final status = CallStatusMapper.mapZegoToApiStatus(
                "incoming_missed_call_clicked");
            log("📞 Missed call clicked → $status");
            throw ();
          },
        ),
        notificationConfig: ZegoCallInvitationNotificationConfig(),
        plugins: [ZegoUIKitSignalingPlugin()],
        config: ZegoCallInvitationConfig(
          canInvitingInCalling: true,
          missedCall: ZegoCallInvitationMissedCallConfig(),
        ),
        requireConfig: (data) {
          return data.type == ZegoCallInvitationType.videoCall
              ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
              : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
        },
      );

      log("✅ Zego Call Service initialized");
    } catch (e) {
      log("❌ Failed during session init: $e");
      Fluttertoast.showToast(msg: "User session failed");
    }
  }
}

// For status mapping
class CallStatusMapper {
  static String mapZegoToApiStatus(String zegoStatus) {
    switch (zegoStatus) {
      case "outgoing_call_accepted":
      case "incoming_call_accepted":
        return "completed";

      case "outgoing_call_timeout":
      case "incoming_call_timeout":
      case "incoming_call_canceled":
        return "missed";

      case "outgoing_call_declined":
      case "incoming_call_declined":
      case "rejected_busy":
        return "rejected";

      case "error":
      default:
        return "failed";
    }
  }
}
