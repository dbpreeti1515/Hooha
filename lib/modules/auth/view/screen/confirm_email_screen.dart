import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/controller/auth_controller.dart';
import 'package:pinput/pinput.dart'; // Import pinput package
import '../../../../routes/app_pages.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/customTexts/my_sf_text.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/customTexts/my_text.dart';

class ConfirmEmailScreen extends StatefulWidget {
  final String email;
  const ConfirmEmailScreen({super.key, required this.email});

  @override
  State<ConfirmEmailScreen> createState() => _ConfirmEmailScreenState();
}

class _ConfirmEmailScreenState extends State<ConfirmEmailScreen> {
  final controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    // Get height and width from AppSizer
    var height = AppSizer.height;
    var width = AppSizer.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C), // Set background color
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: height *
                      0.2), // Add padding to avoid content overlap with button
              child: Column(
                children: [
                  Center(
                    child: SizedBox(
                      width: width * 0.9,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: AppSizer.vertical30),

                          // Confirm email title
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              MyMarkoOneText(
                                text: "Confirm your email ",
                                fontSize: AppSizer.fontSize20,
                                color: AppColors.white,
                              ),
                              Image.asset(AppImages.email_box,
                                  width: width * 0.08),
                            ],
                          ),

                          SizedBox(height: AppSizer.vertical10),

                          // Description text
                          MySFText(
                            text:
                                "We sent your code to ${widget.email}, go ahead and enter it below.",
                            fontSize: AppSizer.fontSize14,
                            color: AppColors.white,
                          ),

                          SizedBox(height: AppSizer.vertical10),

                          // OTP Input fields (using Pinput package)
                          Center(
                            child: Pinput(
                              controller: controller.otpController,
                              length: 4,
                              showCursor: true,
                              defaultPinTheme: PinTheme(
                                width: 50,
                                height: 50,
                                textStyle: TextStyle(
                                    fontSize: 20, color: AppColors.white),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppColors.white),
                                ),
                              ),
                              onCompleted: (pin) {
                                print("OTP entered: $pin");
                              },
                            ),
                          ),

                          SizedBox(height: AppSizer.vertical10),

                          // "I didn't receive a code? Resend" text
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MySubheadingText(
                                text: AppText.rememberPassword,
                                fontSize: AppSizer
                                    .fontSize14, // Use AppSizer for font size
                                color: AppColors.white,
                              ),
                              InkWell(
                                onTap: () {
                                  context.push(AppRoutes.SIGNIN_SCREEN);
                                },
                                child: MySFText(
                                  text: AppText.signIn,
                                  fontSize: AppSizer
                                      .fontSize14, // Use AppSizer for font size
                                  color: AppColors.pink,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: AppSizer.vertical30),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Continue button at the bottom of the screen
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: AppSizer.vertical30,
                  left: AppSizer.horizontal15,
                  right: AppSizer.horizontal15),
              child: CustomElevatedButton(
                text: "Continue",
                onPressed: () {
                  controller.otpVerification(
                      context,
                      controller.emailController.text,
                      AppRoutes.RESET_PASSWORD_SCREEN);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
