import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/modules/profile/controller/cms_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import '../controller/welcome_screen_controller.dart';

class WelcomeScreenView extends StatelessWidget {
  WelcomeScreenView({super.key});

  final CmsController cmsController = Get.put(CmsController());
  final controller = Get.put(WelcomeScreenController());
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        body: Stack(
      children: [
        Center(child: Image.asset('assets/images/logo.png', width: width * 0.4)),
        Container(
          height: height,
          width: width,
          // color: AppColor.appColorPurple.withOpacity(0.85),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                AppColors.pink.withOpacity(0.95),
                AppColors.pink.withOpacity(0.8),
                AppColors.pink.withOpacity(0.5),
                AppColors.pink.withOpacity(0.4),
                AppColors.pink.withOpacity(0.3),
                AppColors.pink.withOpacity(0.2),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: width * 0.85,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomElevatedButton(
                  // horizontalPadding: width * 0.22,
                  text: 'Create an Account',
                  onPressed: () {
                    if (controller.checkBox.value) {
                      Get.toNamed(AppRoutes.SIGNUP_SCREEN);
                      UserPreferences().setWelcomeIsFirstTime(true);
                    } else {
                      Fluttertoast.showToast(
                          msg: "Please accept the Terms & Conditions",
                          backgroundColor: AppColors.error,
                          textColor: AppColors.white);
                    }
                  },
                  transparent: true,
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                Center(
                  child: CustomElevatedButton(
                    // horizontalPadding: width * 0.28,
                    text: 'Get Started',
                    onPressed: () {
                      if (controller.checkBox.value) {
                        Get.toNamed(AppRoutes.SIGNIN_SCREEN);
                        UserPreferences().setWelcomeIsFirstTime(true);
                      } else {
                        Fluttertoast.showToast(
                            msg: "Please accept the Terms & Conditions",
                            backgroundColor: AppColors.error,
                            textColor: AppColors.white);
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: height * 0.035,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => Theme(
                        data: Theme.of(context).copyWith(
                          checkboxTheme: CheckboxThemeData(
                            side: BorderSide(
                                color: AppColors.pink,
                                width:
                                    2), // Change to your desired border color
                          ),
                        ),
                        child: Checkbox(
                          activeColor: AppColors.pink,
                          checkColor: Colors.white,
                          value: controller.checkBox.value,
                          onChanged: (value) {
                            controller.checkBox.value = value!;
                          },
                        ),
                      ),
                    ),
                    Flexible(
                      child: MyClickableText(
                        fontSize: width * 0.035,
                        onPrivacyPolicyTap: () {
                          context.push(AppRoutes.PRIVACY_POLICY_SCREEN,
                              extra: "Privacy Policy");
                        },
                        onCookiesPolicyTap: () {
                          context.push(AppRoutes.PRIVACY_POLICY_SCREEN,
                              extra: "Terms & Conditions");
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height * 0.08,
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }
}
