import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/profile/controller/setting_screen_controller.dart';
import 'package:hooha/modules/profile/view/widgets/delete_account_dialogue.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_app_bar.dart';
import '../../../../utils/constants/app_images.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  final SettingScreenController controller = Get.put(SettingScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      appBar:
          CustomAppBar(title: "Setting", context: context, isBackIcon: true),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.width * 0.05,
          vertical: AppSizer.height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SettingsItem(
              icon: AppImages.notification_status,
              title: "Notification",
              onTap: () {
                context.push(AppRoutes.NOTIFICATION_SETTTING_SCREEN);
              },
            ),
            SizedBox(height: AppSizer.vertical10),
            SettingsItem(
              icon: AppImages.ic_privacy_policy,
              title: "Privacy Policy",
              onTap: () {
                context.push(AppRoutes.PRIVACY_POLICY_SCREEN, extra: "Privacy Policy");
              },
            ),
            SizedBox(height: AppSizer.vertical10),
            SettingsItem(
              icon: AppImages.ic_privacy_policy,
              title: "Terms & Conditions",
              onTap: () {
                context.push(AppRoutes.PRIVACY_POLICY_SCREEN, extra: "Terms & Conditions");
              },
            ),
            SizedBox(height: AppSizer.vertical10),
            SettingsItem(
              icon: AppImages.logout,
              title: "Delete Account",
              onTap: () {
                showDeleteAccountDialog(
                  context,
                  confirmTap: () => controller.deleteAccount(context),
                );
              },
              backgroundColor: Color(0xff370B29),
              borderColor: Color(0xffE92D1F),
            ),
            SizedBox(height: AppSizer.vertical10),
            SettingsItem(
              icon: AppImages.logout,
              title: "Logout",
              onTap: () {
                controller.logOutAccount(context);
              },
              backgroundColor: Color(0xff370B29),
              borderColor: Color(0xffE92D1F),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color borderColor;

  const SettingsItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.backgroundColor = Colors.transparent,
    this.borderColor = const Color(0xffB3B3B3),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            vertical: AppSizer.vertical8, horizontal: AppSizer.horizontal10),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: borderColor.withAlpha((0.8 * 255).round()),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(width: AppSizer.width * 0.03),
            Image.asset(
              icon,
              width: AppSizer.width * 0.06,
            ),
            SizedBox(width: AppSizer.width * 0.03),
            MySFText(
              text: title,
              fontSize: AppSizer.fontSize14,
              color: AppColors.white,
            ),
            Spacer(),
            title == "Logout" || title == "Delete Account"
                ? SizedBox()
                : Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.white.withAlpha((0.7 * 255).round()),
                    size: 16,
                  ),
            SizedBox(width: AppSizer.width * 0.03),
          ],
        ),
      ),
    );
  }
}
