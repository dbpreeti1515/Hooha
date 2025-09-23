import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/validator/validator.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/common/my_text_field.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizer.dart'; // Import AppSizer
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/auth_controller.dart'; // Import AppSvg for lock icon

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final controller = Get.put(AuthController()); // Get AuthController instance
  RxBool obscurePassword = true.obs;
  RxBool obscureConfirmPassword = true.obs;

  @override
  Widget build(BuildContext context) {
    print("-----------------------build ddd");
    // Get height and width from AppSizer
    // var height = AppSizer.height;
    var width = AppSizer.width;
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: Color(0xFF0B022C), // Set background color
      body: Stack(
        children: [
          // Main content
          SingleChildScrollView(
            child: Center(
              child: SizedBox(
                width: width * 0.9,
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppSizer.vertical30),

                      // Create Password title with lock icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          MyMarkoOneText(
                            text: "Reset password ",
                            fontSize: AppSizer.fontSize20,
                            color: AppColors.white,
                          ),
                          Image.asset(AppImages.key_lock, width: width * 0.08),
                        ],
                      ),

                      SizedBox(height: AppSizer.vertical10),

                      // Time to set password
                      MySFText(
                        text:
                            "Forgot your password? No worries — it happens! Let’s get you a new one.",
                        fontSize: AppSizer.fontSize14,
                        color: AppColors.white,
                      ),

                      SizedBox(height: AppSizer.vertical20),

                      // Password field with Obx to listen to password visibility change
                      MyTextFiled(
                          controller: controller.newPasswordController,
                          hintText: "Your password",
                          title: "Password",
                          isPassword: true,
                          onTap: () {
                            obscurePassword.value = !obscurePassword
                                .value; // This won't trigger a full rebuild
                          },
                          validator: (value) {
                            return Validator.validatePassword(value);
                          }),

                      SizedBox(height: AppSizer.vertical15),

                      // Confirm Password field with Obx to listen to confirm password visibility change
                      MyTextFiled(
                          controller: controller.newConfirmPasswordController,
                          hintText: "Confirm password",
                          title: "Confirm password",
                          isPassword: true,
                          onTap: () {
                            obscureConfirmPassword.value =
                                !obscureConfirmPassword
                                    .value; // This won't trigger a full rebuild
                          },
                          validator: (value) {
                            if (value !=
                                controller.newPasswordController.text) {
                              return "Password does not match";
                            }
                            return null;
                          }),

                      SizedBox(height: AppSizer.vertical30),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Set Password button aligned at the bottom of the screen
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: AppSizer.vertical30,
                  left: AppSizer.horizontal15,
                  right: AppSizer.horizontal15),
              child: CustomElevatedButton(
                text: "Reset My Password",
                onPressed: () {
                  controller.resetPassword(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
