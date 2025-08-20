import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:hooha/modules/profile/controller/setting_screen_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  PrivacyPolicyScreen({super.key});

  final SettingScreenController controller =
      Get.find<SettingScreenController>();

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
          title: "Privacy Policy", context: context, isBackIcon: true),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: EdgeInsets.all(mq.width * .05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // MySFText(
              //   text: controller.privacyPolicyTitle.value,
              //   fontSize: AppSizer.fontSize18,
              //   color: AppColors.white,
              //   fontWeight: FontWeight.w500,
              // ),
              MySFText(
                text: controller.privacyPolicyDescription.value,
                fontSize: AppSizer.fontSize14,
                color: AppColors.white,
                fontWeight: FontWeight.w500,
              ),
              Spacer(),
              Align(
                alignment: Alignment.bottomCenter,
                child: MySFText(
                  text: controller.privacyPolicycreatedAt.value,
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.lightgrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
