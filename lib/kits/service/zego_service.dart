import 'dart:async';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../constants/zego_constant.dart';

class ZegoService {
  final CurrentUserController currentUserController = Get.find();
  // final ChatController chatController = Get.find();
  final CallController controller = Get.put(CallController());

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
            Future.wait([
              controller.startCall("audio", caller.id),
              controller.callEnd(status)
            ]);
          },
          onIncomingCallReceived:
              (callID, caller, callType, callees, customData) async {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_received");
            log("📞 Incoming call received → $status ${caller.id} $caller");
            await Future.wait([
              controller.startCall("audio", caller.id),
            ]);
          },
          onIncomingCallAcceptButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_accepted");
            log("📞 Accept button pressed → $status");
            // controller.startCall(callType, callReceiverId)
            controller.callEnd(status);
          },
          onIncomingCallTimeout: (callID, caller) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_timeout");
            log("📞 Incoming call timeout → $status");
            controller.callEnd(status); // Call API when call times out
          },
          onOutgoingCallAccepted: (callID, callee) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_accepted");
            log("📞 Outgoing call accepted → $status");
            controller
                .callEnd(status); // Call API when outgoing call is accepted
          },
          onOutgoingCallDeclined: (callID, callee, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_declined");
            log("📞 Outgoing call declined → $status");
            controller
                .callEnd(status); // Call API when outgoing call is declined
          },
          onOutgoingCallCancelButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_canceled");
            log("📞 Outgoing call cancel button pressed → $status");
            controller
                .callEnd(status); // Call API when outgoing call is canceled
          },
          onOutgoingCallTimeout: (callID, callees, isVideoCall) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_timeout");
            log("📞 Outgoing call timeout → $status");
            controller.callEnd(status); // Call API when outgoing call times out
          },
          onError: (error) {
            final status = CallStatusMapper.mapZegoToApiStatus("error");
            log("❌ Error occurred → $status");
            controller.callEnd(status); // Call API when an error occurs
          },
          onOutgoingCallSent: (callID, caller, callType, callees, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_sent");
            print("📞 Outgoing call sent → $status ***** $callID");
          },
          onOutgoingCallRejectedCauseBusy: (callID, callee, customData) {
            final status = CallStatusMapper.mapZegoToApiStatus("rejected_busy");
            log("📞 Outgoing call rejected cause busy → $status");
            controller.callEnd(
                status); // Call API when outgoing call is rejected due to busy
          },
          onIncomingCallDeclineButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_declined");
            log("📞 Decline button pressed → $status");
            controller.callEnd(status);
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
            throw (controller.callEnd(status));
          },
        ),
        notificationConfig: ZegoCallInvitationNotificationConfig(
          androidNotificationConfig: ZegoCallAndroidNotificationConfig(
            vibrate: true,
            sound: "zego_incoming",
            channelID: "zego_call",
            channelName: "Hooha Notifications",
          ),
          iOSNotificationConfig: ZegoCallIOSNotificationConfig(
              appName: "Hooha App", isSandboxEnvironment: true),
        ),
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
      case "incoming_call_accepted":
        return "incoming";

      case "outgoing_call_sent":
      case "outgoing_call_accepted":
        return "outgoing";

      case "incoming_call_timeout":
      case "incoming_call_canceled":
      case "incoming_missed_call_clicked":
      case "missed_call_dialback_failed":
        return "missed";

      case "incoming_call_declined":
      case "outgoing_call_declined":
      case "rejected_busy":
        return "rejected";

      case "error":
      case "outgoing_call_timeout":
      default:
        return "failed";
    }
  }
}
