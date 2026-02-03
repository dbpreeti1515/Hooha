import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../modules/dashboard/controllers/bottomNavigationBarController.dart';
import '../../routes/app_pages.dart';
import '../constants/zego_constant.dart';

class ZegoService extends GetxController {
  final CurrentUserController currentUserController = Get.find();
  final CallController controller = Get.put(CallController());

  Timer? _autoEndTimer;

  ZegoService(BuildContext _);

  @override
  void onInit() {
    super.onInit();
    initializeSession();
  }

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

//  I ran the app and this opens the home screen and navigate me to the App Info of the app within a second like it has not showed me the window of permission for a second only and did navigate me to the App Info and this log showed :
// "System alert window permission denied, aborting init." Please check the debug console also. 

      // if (!await _ensureOverlayPermission()) {
      //   log("⚠️ [ZegoService] System alert window permission denied, aborting init.");
      //   return;
      // }

      ZegoUIKitPrebuiltCallInvitationService().init(
        appID: ZegoConfig.appId,
        appSign: ZegoConfig.appSign, 
        userID: userId,
        userName: name,
        plugins: [ZegoUIKitSignalingPlugin()],

        //
        events: ZegoUIKitPrebuiltCallEvents(
          onCallEnd:
              (ZegoCallEndEvent event, void Function() defaultAction) async {
            log("📴 [ZegoService] onCallEnd triggered → ${event.reason}");
            defaultAction.call();

            // Small delay ensures Zego finishes its teardown
            await Future.delayed(const Duration(milliseconds: 300));
            log("🧹 [ZegoService] Call teardown complete, preparing navigation...");

            _handlePostCallNavigation("onCallEnd");
          },
        ),

        // =======================
        // 📞 INVITATION EVENTS
        // =======================
        invitationEvents: ZegoUIKitPrebuiltCallInvitationEvents(
          //-- Fired when the caller cancels the invitation before being answered

          onIncomingCallCanceled: (callID, caller, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_canceled");
            log("📞 Incoming call canceled → $status");
            log("📞 [EVENT] onIncomingCallCanceled | callID:$callID | caller:${caller.id}");

            Future.wait([
              controller.startCall("audio", caller.id),
              controller.callEnd(status)
            ]);
            _cancelAutoEndTimer();
          },

          // Fired when you (the receiver) get an incoming call notification
          onIncomingCallReceived:
              (callID, caller, callType, callees, customData) async {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_received");
            log("📞 Incoming call received → $status ${caller.id} $caller");
            log("📞 [EVENT] onIncomingCallReceived | callType:$callType | from:${caller.id}");

            await Future.wait([
              controller.startCall("audio", caller.id),
            ]);
          },

          // Fired when you (the receiver) press the “Accept” button
          onIncomingCallAcceptButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_accepted");
            log("📞 Accept button pressed → $status");
            log("✅ [EVENT] onIncomingCallAcceptButtonPressed");

            controller.callEnd(status);

            _startAutoEndTimer("incoming_call_accepted");
          },

          // Fired when no one answers the call (timeout)
          onIncomingCallTimeout: (callID, caller) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_timeout");
            log("📞 Incoming call timeout → $status");
            log("⏰ [EVENT] onIncomingCallTimeout | caller:${caller.id}");

            controller.callEnd(status); // Call API when call times out
            _cancelAutoEndTimer();
          },

          // Fired when the receiver accepts the outgoing call (caller side)
          onOutgoingCallAccepted: (callID, callee) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_accepted");
            log("📞 Outgoing call accepted → $status");
            log("📞 [EVENT] onOutgoingCallAccepted | callee:${callee.id}");

            controller.callEnd(status); // Call API when outgoing call is accepted
            // _startAutoEndTimer(callID);
          },

          // Fired when the receiver rejects the call
          onOutgoingCallDeclined: (callID, callee, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_declined");
            log("📞 Outgoing call declined → $status");
            log("🚫 [EVENT] onOutgoingCallDeclined | callee:${callee.id}");

            controller
                .callEnd(status); // Call API when outgoing call is declined
            _cancelAutoEndTimer();
          },

          // Fired when caller cancels outgoing call before accepted
          onOutgoingCallCancelButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_canceled");
            log("📞 Outgoing call cancel button pressed → $status");
            log("🛑 [EVENT] onOutgoingCallCancelButtonPressed");

            controller
                .callEnd(status); // Call API when outgoing call is canceled
            _cancelAutoEndTimer();
          },

          // Fired when call invitation times out (no answer)
          onOutgoingCallTimeout: (callID, callees, isVideoCall) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_timeout");
            log("📞 Outgoing call timeout → $status");
            log("⏱ [EVENT] onOutgoingCallTimeout | callID:$callID");

            controller.callEnd(status); // Call API when outgoing call times out
            _cancelAutoEndTimer();
          },

          // Fired when SDK catches a general error
          onError: (error) {
            final status = CallStatusMapper.mapZegoToApiStatus("error");
            log("❌ Error occurred → $status");
            log("❌ [EVENT] onError → ${error.toString()}");

            controller.callEnd(status); // Call API when an error occurs
            _cancelAutoEndTimer();
          },

          // Fired after caller sends an invitation
          onOutgoingCallSent: (callID, caller, callType, callees, customData) {
            final status =
                CallStatusMapper.mapZegoToApiStatus("outgoing_call_sent");
            print("📞 Outgoing call sent → $status ***** $callID");
            log("📤 [EVENT] onOutgoingCallSent | callID:$callID | to:${callees.map((e) => e.id).join(", ")}");
          },

          // Fired when receiver is busy (already in another call)
          onOutgoingCallRejectedCauseBusy: (callID, callee, customData) {
            final status = CallStatusMapper.mapZegoToApiStatus("rejected_busy");
            log("📞 Outgoing call rejected cause busy → $status");
            log("📵 [EVENT] onOutgoingCallRejectedCauseBusy | callee:${callee.id}");

            controller.callEnd(
                status); // Call API when outgoing call is rejected due to busy
          },

          // Fired when you decline an incoming call
          onIncomingCallDeclineButtonPressed: () {
            final status =
                CallStatusMapper.mapZegoToApiStatus("incoming_call_declined");
            log("📞 Decline button pressed → $status");
            log("🙅 [EVENT] onIncomingCallDeclineButtonPressed");

            controller.callEnd(status);
          },

          // Fired when dial-back of missed call fails
          onIncomingMissedCallDialBackFailed: () {
            final status = CallStatusMapper.mapZegoToApiStatus(
                "missed_call_dialback_failed");
            log("📞 Missed call dial back failed → $status");
            log("❌ [EVENT] onIncomingMissedCallDialBackFailed");
          },

          // Fired when user clicks a missed call notification
          onIncomingMissedCallClicked:
              (callID, caller, callType, callees, customData, defaultAction) {
            final status = CallStatusMapper.mapZegoToApiStatus(
                "incoming_missed_call_clicked");
            log("📞 Missed call clicked → $status");
            log("🔔 [EVENT] onIncomingMissedCallClicked | callID:$callID");

            throw (controller.callEnd(status));
          },
        ),

        // Local notification config
        notificationConfig: ZegoCallInvitationNotificationConfig(
          androidNotificationConfig: ZegoCallAndroidNotificationConfig(
            showFullScreen: true,
            callChannel: ZegoCallAndroidNotificationChannelConfig(
              channelID: "zego_call",
              channelName: "Hooha Call",
              sound: "zego_incoming",
              vibrate: true,
              icon: "ic_launcher",
            ),
            messageChannel: ZegoCallAndroidNotificationChannelConfig(
              channelID: "zego_message",
              channelName: "Hooha Message",
              icon: "ic_launcher",
            ),
            missedCallChannel: ZegoCallAndroidNotificationChannelConfig(
              channelID: "zego_missed_call",
              channelName: "Hooha Missed Call",
              icon: "ic_launcher",
            ),
          ),
          iOSNotificationConfig: ZegoCallIOSNotificationConfig(
            appName: "Hooha App",
            isSandboxEnvironment: true,
          ),
        ),
        config: ZegoCallInvitationConfig(
          permissions: const [
            ZegoCallInvitationPermission.camera,
            ZegoCallInvitationPermission.microphone,
            ZegoCallInvitationPermission.systemAlertWindow,
          ],
          canInvitingInCalling: true,
          missedCall: ZegoCallInvitationMissedCallConfig(),
        ),
        requireConfig: (data) {
          final config = data.type == ZegoCallInvitationType.videoCall
              ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
              : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();

          log("⚙️ [ZegoService] requireConfig | callType: ${data.type}");
          return config;
        },
      );

      log("✅ Zego Call Service initialized");
    } catch (e) {
      log("❌ Failed during session init: $e");
      Fluttertoast.showToast(msg: "User session failed");
    }
  }

  /// Start timer to auto end call based on plan
  /// Timer logic
  void _startAutoEndTimer(String callID) {
    _cancelAutoEndTimer();

    final remainingMinutes =
        currentUserController.userModel.value?.data?.remainingCallMinutes ?? 0;

    log("⏱ [ZegoService] Preparing auto-end timer | callID: $callID | remainingCallMinutes: $remainingMinutes");

    if (remainingMinutes <= 0) {
      log("⚠️ [ZegoService] remainingCallMinutes = 0, skipping timer.");
      return;
    }

    // DEBUG: For testing, reduce duration to 10 seconds
    final debugDuration = const Duration(seconds: 10);
    final actualDuration = Duration(minutes: remainingMinutes);

    final duration = kDebugMode ? debugDuration : actualDuration;
    // final duration = actualDuration;

    _autoEndTimer = Timer(duration, () async {
      log("🔚 [ZegoService] Timer expired! Auto-ending call after $remainingMinutes minutes (callID: $callID)");

      final hangupContext = _obtainRootContext();
      if (hangupContext == null) {
        log("⚠️ [ZegoService] No root BuildContext found, cannot hangUp!");
        return;
      }

      try {
        await ZegoUIKitPrebuiltCallController().hangUp(
          hangupContext,
        );

        log("✅ [ZegoService] Call ended automatically due to time limit. || remainingCallMinutes: $remainingMinutes");
        await controller.callEnd("failed");
        Fluttertoast.showToast(
          msg: "Call ended — Plan time limit reached", 
        );

        _handlePostCallNavigation("autoEndTimer");
      } catch (e, s) {
        log("❌ [ZegoService] Failed to auto hang up: $e\n$s");
      }
    });

    log("▶️ [ZegoService] Auto-end timer started for $remainingMinutes minutes (${duration.inSeconds}s actual)");
  }

  void _cancelAutoEndTimer() {
    if (_autoEndTimer != null) {
      log("⏹ [ZegoService] Canceling active auto-end timer...");
      _autoEndTimer!.cancel();
      _autoEndTimer = null;
    } else {
      log("ℹ️ [ZegoService] No active timer to cancel.");
    }
  }
  BuildContext? _obtainRootContext() {
    final navigatorKey = AppGoRouter.router.routerDelegate.navigatorKey;
    return navigatorKey.currentContext;
  }

  Future<bool> _ensureOverlayPermission() async {
    if (!Platform.isAndroid) {
      return true;
    }

    final status = await Permission.systemAlertWindow.status;
    if (status.isGranted) {
      return true;
    }

    final result = await Permission.systemAlertWindow.request();
    if (result.isGranted) {
      return true;
    }

    Fluttertoast.showToast(
      msg: "Enable “Display over other apps” to receive call invitations when the app is closed.",
    );
    // openAppSettings();
    return false;
  }

  void _handlePostCallNavigation(String origin) {
    final rootContext = _obtainRootContext();
    if (rootContext == null) {
      log("⚠️ [ZegoService] [$origin] Unable to obtain root context for navigation");
      return;
    }

    final router = GoRouter.of(rootContext);
    log("🔙 [ZegoService] [$origin] Navigating to dashboard...");

    if (router.canPop()) {
      try {
        router.pop();
      } catch (e) {
        log("⚠️ [ZegoService] [$origin] router.pop failed: $e");
      }
    }

    if (Get.isRegistered<NavigationMenuController>()) {
      Get.delete<NavigationMenuController>();
    }

    router.go('${AppRoutes.DASHBOARD_VIEW}?preferredIndex=3');
    final routeInfo = router.routeInformationProvider.value;
    final currentLocation = routeInfo.uri.toString();
    log("📍 [$origin] Current route location: $currentLocation");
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
