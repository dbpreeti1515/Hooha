// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/constants/app_images.dart';
// import 'package:hooha/utils/constants/app_sizer.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';
// import '../../../../utils/common/custom_app_bar.dart';
//
// class SettingsScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF0B022C),
//       appBar: CustomAppBar(title: "Setting", context: context, isBackIcon: true),
//       body: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: AppSizer.width * 0.05,
//           vertical: AppSizer.height * 0.05,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Notification Container
//             GestureDetector(
//               onTap: () {
//                 // Navigate to Notification screen
//                 // Get.to(() => NotificationScreen());
//               },
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical:  AppSizer.vertical6, horizontal: AppSizer.horizontal10),
//                 decoration: BoxDecoration(
//                   color: Colors.transparent,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                     color: AppColors.white.withOpacity(0.3),  // Light border color
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     SizedBox(width: AppSizer.width * 0.03),
//                     Image.asset(
//                       AppImages.notification_status,
//                       width: AppSizer.width * 0.06,),
//                     SizedBox(width: AppSizer.width * 0.03),
//                     MySFText(
//                       text: "Notification",
//                       fontSize: AppSizer.fontSize16,
//                       color: AppColors.white,
//                     ),
//                     Spacer(),
//                     Icon(
//                       Icons.arrow_forward_ios,
//                       color: AppColors.white.withOpacity(0.7),
//                       size: 16,
//                     ),
//                     SizedBox(width: AppSizer.width * 0.03),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: AppSizer.vertical10),
//
//             // Privacy Policy Container
//             GestureDetector(
//               onTap: () {
//                 // Navigate to Notification screen
//                 // Get.to(() => NotificationScreen());
//               },
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical:  AppSizer.vertical6, horizontal: AppSizer.horizontal10),
//                 decoration: BoxDecoration(
//                   color: Colors.transparent,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                     color: AppColors.white.withOpacity(0.3),  // Light border color
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     SizedBox(width: AppSizer.width * 0.03),
//                     Image.asset(
//                       AppImages.ic_privacy_policy,
//                       width: AppSizer.width * 0.06,),
//                     SizedBox(width: AppSizer.width * 0.03),
//                     MySFText(
//                       text: "Notification",
//                       fontSize: AppSizer.fontSize16,
//                       color: AppColors.white,
//                     ),
//                     Spacer(),
//                     Icon(
//                       Icons.arrow_forward_ios,
//                       color: AppColors.white.withOpacity(0.7),
//                       size: 16,
//                     ),
//                     SizedBox(width: AppSizer.width * 0.03),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: AppSizer.vertical10),
//
//             // Logout Button Container
//             GestureDetector(
//               onTap: () {
//                 // Navigate to Notification screen
//                 // Get.to(() => NotificationScreen());
//               },
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: AppSizer.vertical6, horizontal: AppSizer.horizontal10),
//                 decoration: BoxDecoration(
//                   color: Color(0xff370B29),
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                     color: Color(0xfffE92D1F).withOpacity(0.8),  // Light border color
//                     width: 1,
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     SizedBox(width: AppSizer.width * 0.03),
//                     Image.asset(
//                       AppImages.logout,
//                       width: AppSizer.width * 0.06,),
//                     SizedBox(width: AppSizer.width * 0.03),
//                     MySFText(
//                       text: "Logout",
//                       fontSize: AppSizer.fontSize16,
//                       color: AppColors.white,
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/profile/controller/profile_setting_screen_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_app_bar.dart';
import '../../../../utils/constants/app_images.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  final ProfileSettingScreenController controller =
      Get.find<ProfileSettingScreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      appBar:
          CustomAppBar(title: "Setting", context: context, isBackIcon: true),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.width * 0.05,
          vertical: AppSizer.height * 0.05,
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
                context.push(AppRoutes.PRIVACY_POLICY_SCREEN);
              },
            ),
            SizedBox(height: AppSizer.vertical10),
            SettingsItem(
              icon: AppImages.logout,
              title: "Logout",
              onTap: () {
                // controller.logOutAccount(context);
                context.go(AppRoutes.SIGNIN_SCREEN);
              },
              backgroundColor: Color(0xff370B29),
              borderColor: Color(0xfffE92D1F),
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
    Key? key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.backgroundColor = Colors.transparent,
    this.borderColor = const Color(0xffB3B3B3),
  }) : super(key: key);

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
            color: borderColor.withOpacity(0.8),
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
            title == "Logout"
                ? SizedBox()
                : Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.white.withOpacity(0.7),
                    size: 16,
                  ),
            SizedBox(width: AppSizer.width * 0.03),
          ],
        ),
      ),
    );
  }
}
