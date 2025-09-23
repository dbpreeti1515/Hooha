import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/profile/controller/setting_screen_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  PrivacyPolicyScreen({super.key});

  final SettingScreenController controller =
      Get.find<SettingScreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: "Privacy Policy", context: context, isBackIcon: true),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Html(
            data: controller.cmsPrivacyHtmlData.value,
            style: {
              'body': Style(
                fontSize: FontSize(AppSizer.fontSize14),
                color: AppColors.white,
              ),
            },
          ),
        );
      }),
    );
  }
}
