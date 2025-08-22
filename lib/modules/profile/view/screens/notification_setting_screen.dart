import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../utils/common/custom_app_bar.dart';
import '../../controller/notification_setting_controller.dart';

class NotificationSettingScreen extends StatelessWidget {
  const NotificationSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Instantiate (or find) the controller
    final NotificationSettingController controller =
        Get.put(NotificationSettingController());

    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      appBar: CustomAppBar(
          title: "Notification", context: context, isBackIcon: true),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizer.width * 0.05,
            vertical: AppSizer.height * 0.01,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // All Notifications toggle
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MySFText(
                        text: "All Notification",
                        color: AppColors.white,
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w600,
                      ),
                      Switch(
                        value: controller.allNotifications.value,
                        activeColor: AppColors.primary,
                        inactiveThumbColor:
                            Colors.white, // White initial thumb color
                        inactiveTrackColor: AppColors.white.withAlpha(
                            (0.8 * 255).round()), // Light track color when off
                        onChanged: (value) {
                          controller.allNotifications.value = value;
                          controller.updateNotificationValue();
                        },
                      ),
                    ],
                  )),

              // Chat & Call Notifications toggle
              Obx(() => Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MySFText(
                                text: "Chat & Call Notifications",
                                color: AppColors.white,
                                fontSize: AppSizer.fontSize16,
                                fontWeight: FontWeight.w600,
                              ),
                              MySFText(
                                text:
                                    "Receive notifications when a new message arrives.",
                                color: AppColors.white
                                    .withAlpha((0.7 * 255).round()),
                                fontSize: AppSizer.fontSize12,
                              ),
                            ],
                          ),
                          Switch(
                            value: controller.chatCallNotifications.value,
                            activeColor: AppColors.primary,
                            inactiveThumbColor:
                                Colors.white, // White initial thumb color
                            inactiveTrackColor: AppColors.white.withAlpha(
                                (0.8 * 255)
                                    .round()), // Light track color when off
                            onChanged: controller.toggleChatCallNotifications,
                          ),
                        ],
                      ),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
