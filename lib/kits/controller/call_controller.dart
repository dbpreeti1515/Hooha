import 'dart:async';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:zego_uikit/zego_uikit.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

import '../../main.dart';
import '../constants/zego_constant.dart';


class CallController extends GetxController {
  final CurrentUserController currentUserController = Get.find();


  late final String currentUserId;
  late final String currentUserName;

  // Connection state from the signaling plugin
  final Rx<ZegoSignalingPluginConnectionState> signalingState =
      ZegoSignalingPluginConnectionState.disconnected.obs;

  StreamSubscription<ZegoSignalingPluginConnectionStateChangedEvent>? _connSub;

  @override
  void onInit() {
    super.onInit();

    currentUserId =
        currentUserController.userModel.value?.data?.userId ?? '';
    currentUserName =
        currentUserController.userModel.value?.data?.name ?? '';

    // Bind to signaling state changes
    _bindSignalingState();
  }

  void _bindSignalingState() {
    final plugin = ZegoUIKit().getSignalingPlugin();
    if (plugin == null) {
      print("❌ Zego signaling plugin not installed. Did you call useSystemCallingUI() in main()?");
      return;
    }

    _connSub = plugin.getConnectionStateStream().listen((event) {
      signalingState.value = event.state;
      print("📡 Zego Signaling State → ${event.state}, action: ${event.action}");
    });
  }

  @override
  void onClose() {
    _connSub?.cancel();
    super.onClose();
  }

  /// Wait until signaling is connected (with timeout)
  Future<bool> _waitUntilConnected({Duration timeout = const Duration(seconds: 10)}) async {
    // Fast path: if already connected
    if (signalingState.value == ZegoSignalingPluginConnectionState.connected) {
      return true;
    }

    final completer = Completer<bool>();
    late final StreamSubscription<ZegoSignalingPluginConnectionStateChangedEvent> sub;
    Timer? timer;

    final plugin = ZegoUIKit().getSignalingPlugin();
    if (plugin == null) return false;

    timer = Timer(timeout, () {
      sub.cancel();
      if (!completer.isCompleted) completer.complete(false);
    });

    sub = plugin.getConnectionStateStream().listen((event) {
      signalingState.value = event.state;
      if (event.state == ZegoSignalingPluginConnectionState.connected) {
        timer?.cancel();
        sub.cancel();
        if (!completer.isCompleted) completer.complete(true);
      }
    });

    return completer.future;
  }

  Future<void> callUser({
    required String targetUserId,
    required String targetUserName,
    required bool isVideo,
  }) async {
    if (currentUserId.isEmpty) {
      Fluttertoast.showToast(msg: "User not ready. Try again.");
      print("❌ callUser blocked: currentUserId empty");
      return;
    }

    // Ensure plugin exists
    if (ZegoUIKit().getSignalingPlugin() == null) {
      Fluttertoast.showToast(msg: "Calling not ready. Try again in a moment.");
      print("❌ callUser blocked: signaling plugin is null (useSystemCallingUI missing?)");
      return;
    }

    // Wait until signaling is truly connected
    if (signalingState.value != ZegoSignalingPluginConnectionState.connected) {
      Fluttertoast.showToast(msg: "Connecting… please wait");

      final ok = await _waitUntilConnected(); // wait until connected
      if (!ok) {
        Fluttertoast.showToast(msg: "Still connecting. Try again.");
        print("⛔ callUser aborted: signaling stayed ${signalingState.value}");
        return;
      }
    }

    // Send the invitation now that signaling is connected
    final ok = await ZegoUIKitPrebuiltCallInvitationService().send(
      invitees: [ZegoCallUser(targetUserId, targetUserName)],
      isVideoCall: isVideo,
      callID: "call_${currentUserId}_$targetUserId",
      notificationTitle: isVideo ? "Video Call" : "Voice Call",
      notificationMessage: "$currentUserName is calling you",
    );

    if (ok) {
      print("....ok is ok......Value of isVideo: $isVideo....");
      Fluttertoast.showToast(msg: "Call invitation sent");
      print("📞 Call invitation sent → $targetUserId");
    } else {
      print("....ok is not ok......Value of isVideo: $isVideo....");
      Fluttertoast.showToast(msg: "Failed to send call");
      print("❌ send() returned false");
    }
  }
}


// class CallController extends GetxController {
//   final CurrentUserController currentUserController = Get.find();

//   String currentUserId = "";
//   String currentUserName = "";
//   RxBool isInitialized = false.obs;
  

//   @override
//   void onInit() {
//     super.onInit();
//     initZegoCallInvitationService();
//   }

//   /// Initialize Zego Call Invitation Service
//   void initZegoCallInvitationService() {
//     currentUserId = currentUserController.userModel.value?.data?.userId ?? '';
//     currentUserName = currentUserController.userModel.value?.data?.name ?? '';

//     if (currentUserId.isEmpty) {
//       print("❌ CALL CONTROLLER Cannot init Zego: userId is empty");
//       return;
//     }

//     ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(navigatorKey);

//     ZegoUIKitPrebuiltCallInvitationService().init(
//       appID: ZegoConfig.appId,
//       appSign: ZegoConfig.appSign,
//       userID: currentUserId,
//       userName: currentUserName,
//       plugins: [ZegoUIKitSignalingPlugin()],
//       requireConfig: (ZegoCallInvitationData data) {
//         final isVideo = data.type == ZegoCallInvitationType.videoCall;
//         // final isGroup = data.invitees.length > 1;

//         return isVideo
//             ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
//             : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
//       },
//     );

//     isInitialized.value = true; // ✅ mark init complete
//     print("✅ CALL CONTROLLER Zego Call Invitation Service initialized");
//   }

//   Future<void> callUser({
//     required String targetUserId,
//     required bool isVideo,
//   }) async {
//     if (!isInitialized.value) {
//       print("⏳ Call service not ready yet");
//       Fluttertoast.showToast(msg: "Please wait, initializing call service...");
//       return;
//     } else {
//       print("✅ Call service ready");
//       Fluttertoast.showToast(msg: "!!!!!!!");
//     }

//     await ZegoUIKitPrebuiltCallInvitationService().send(
//       invitees: [ZegoCallUser(targetUserId, 'User_$targetUserId')],
//       isVideoCall: isVideo,
//       callID: "call_${currentUserId}_$targetUserId",
//       notificationTitle: isVideo ? "Video Call" : "Voice Call",
//       notificationMessage: "$currentUserName is calling you",
//     );

//     Fluttertoast.showToast(msg: "Call sent successfully");
//   }
// }

