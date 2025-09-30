import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/profile/controller/cms_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  final String pageType; // "Privacy Policy" or "Terms & Conditions"

  PrivacyPolicyScreen({super.key, this.pageType = "Privacy Policy"});

  final CmsController controller = Get.put(CmsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: pageType, context: context, isBackIcon: true),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Get the appropriate content based on pageType
        final content = controller.getCmsContent(pageType);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Html(
            data: content,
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
