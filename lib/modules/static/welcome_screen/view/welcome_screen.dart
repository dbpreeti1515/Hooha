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
        Center(
            child: Column(
          children: [
            SizedBox(height: height * 0.2),
            Image.asset('assets/images/logo_text.png', width: width * 0.5),
          ],
        )),
        Container(
          height: height,
          width: width,
          // color: AppColor.appColorPurple.withOpacity(0.85),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                AppColors.pink.withOpacity(0.3),
                AppColors.pink.withOpacity(0.4),
                AppColors.pink.withOpacity(0.5),
                AppColors.pink.withOpacity(0.6),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            width: width * 0.85,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ReusableButton(
                  text: 'Create an Account',
                  onTap: () {
                    if (controller.checkBox.value) {
                      context.go(AppRoutes.SIGNUP_SCREEN);
                      UserPreferences().setWelcomeIsFirstTimeFalse();
                      print('----getWelcomeIsFirstTime()-----------${UserPreferences().getWelcomeIsFirstTime()}');
                    } else {
                      Fluttertoast.showToast(
                          msg: "Please accept the Terms & Conditions",
                          backgroundColor: AppColors.error,
                          textColor: AppColors.white);
                    }
                  },
                  backgroundColor: AppColors.white,
                  textColor: AppColors.pink,
                  width: width * .85,
                  height: width * .13,
                  borderSide: BorderSide(color: AppColors.pink),
                  borderRadius: width * .035,
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                ReusableButton(
                  text: 'Get Started',
                  onTap: () {
                    if (controller.checkBox.value) {
                      context.go(AppRoutes.SIGNIN_SCREEN);
                      UserPreferences().setWelcomeIsFirstTimeFalse();
                      print('----getWelcomeIsFirstTime()-----------${UserPreferences().getWelcomeIsFirstTime()}');
                    } else {
                      Fluttertoast.showToast(
                          msg: "Please accept the Terms & Conditions",
                          backgroundColor: AppColors.error,
                          textColor: AppColors.white);
                    }
                  },
                  backgroundColor: AppColors.pink,
                  textColor: AppColors.white,
                  width: width * .85,
                  height: width * .13,
                  // borderSide: BorderSide(color: AppColors.pink),
                  borderRadius: width * .035,
                ),
                SizedBox(
                  height: height * 0.035,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => Theme(
                        data: Theme.of(context).copyWith(
                          checkboxTheme: CheckboxThemeData(
                            side: BorderSide(color: AppColors.pink, width: 2),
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
