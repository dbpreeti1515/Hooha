import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/kits/constants/zego_constant.dart';
import 'package:hooha/modules/dashboard/views/dashboard_view.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

class UserSessionInitializer extends StatefulWidget {
  const UserSessionInitializer({super.key});

  @override
  State<UserSessionInitializer> createState() => _UserSessionInitializerState();
}

class _UserSessionInitializerState extends State<UserSessionInitializer> {
  final prefs = UserPreferences();
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // initializeSession();
  }

  Future<void> initializeSession() async {
    try {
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
        userID: "1235",
        userName: "jairam",
        notificationConfig: ZegoCallInvitationNotificationConfig(),  
        plugins: [ZegoUIKitSignalingPlugin()],
        config: ZegoCallInvitationConfig(
          canInvitingInCalling: true,
        ),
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
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return const DashboardView(); // Zego-safe
  }
}
