import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/common/my_text_field.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizer.dart'; // Import AppSizer
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/customTexts/my_text.dart'; // Import AppSvg for lock icon

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  _ForgetPasswordScreenState createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  RxBool obscurePassword = true.obs;
  RxBool obscureConfirmPassword = true.obs;

  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get height and width from AppSizer
    var height = AppSizer.height;
    var width = AppSizer.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C), // Set background color
      body: Stack(
        children: [
          // Main content
          SingleChildScrollView(
            child: Center(
              child: SizedBox(
                width: width * 0.9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: AppSizer.vertical30),

                    // Create Password title with lock icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        MyMarkoOneText(
                          text: "Forget password?",
                          fontSize: AppSizer.fontSize20,
                          color: AppColors.white,
                        ),
                        Image.asset(AppImages.lock, width: width * 0.08),
                      ],
                    ),

                    SizedBox(height: AppSizer.vertical10),

                    // Time to set password
                    MySFText(
                      text:"Let’s create a new one and make your account secure again.",
                      fontSize: AppSizer.fontSize14,
                      color: AppColors.white,
                    ),

                    SizedBox(height: AppSizer.vertical20),

                    // Password field
                    MyTextFiled(
                      controller: passwordController,
                      hintText: "Your email address",
                      title: "Email address",
                      onTap: () {
                        setState(() {
                          obscurePassword.value = !obscurePassword.value;
                        });
                      },
                    ),

                    SizedBox(height: AppSizer.vertical10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MySubheadingText(
                          text: AppText.rememberPassword,
                          fontSize: AppSizer.fontSize14,  // Use AppSizer for font size
                          color: AppColors.white,
                        ),
                        InkWell(
                          onTap: () {
                            context.push(AppRoutes.SIGNIN_SCREEN);
                          },
                          child: MySFText(
                            text: AppText.signIn,
                            fontSize: AppSizer.fontSize14,  // Use AppSizer for font size
                            color: AppColors.pink,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Set Password button aligned at the bottom of the screen
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: AppSizer.vertical30, left: AppSizer.horizontal15, right: AppSizer.horizontal15),
              child: CustomElevatedButton(
                text: "Set Password",
                onPressed: () {
                  context.push(AppRoutes.CONFIRM_EMAIL_SCREEN);
                },
              ),
            ),
          ),

        ],
      ),
    );
  }
}
