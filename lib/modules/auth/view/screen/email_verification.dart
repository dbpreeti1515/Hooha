import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/auth/controller/auth_controller.dart';
import 'package:pinput/pinput.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/customTexts/my_sf_text.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/customTexts/my_text.dart';

class EmailVerificationScreen extends StatefulWidget {
  final String email;
  const EmailVerificationScreen({super.key, required this.email});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final controller = Get.put(AuthController());

// -- For resend otp timer
  // Timer? _timer;
  // int _remainingSeconds = 30;
  // bool _canResend = false;

  // @override
  // void initState() {
  //   super.initState();
  //   _startTimer();
  // }

  // void _startTimer() {
  //   _timer?.cancel(); // Cancel existing timer if any
  //   _canResend = false;
  //   _remainingSeconds = 30;
  //   _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
  //     if (_remainingSeconds > 0) {
  //       setState(() {
  //         _remainingSeconds--;
  //       });
  //     } else {
  //       setState(() {
  //         _canResend = true;
  //       });
  //       _timer?.cancel();
  //     }
  //   });
  // }

  // void _resendOtp() {
  //   if (_canResend) {
  //     controller.resendOtp(context, widget.email);
  //     _startTimer(); // Restart timer after resending
  //   }
  // }

  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    var height = AppSizer.height;
    var width = AppSizer.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(bottom: height * 0.2),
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
                                text: "Verify your email",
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

                          // ------  Resend OTP and timer text
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.center,
                          //   children: [
                          //     if (!_canResend)
                          //       MySFText(
                          //         text: "Resend otp in $_remainingSeconds seconds",
                          //         fontSize: AppSizer.fontSize14,
                          //         color: AppColors.white,
                          //       ),
                          //     if (_canResend)
                          //       TextButton(
                          //         onPressed: _resendOtp,
                          //         style: TextButton.styleFrom(
                          //           padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          //           backgroundColor: AppColors.primary.withOpacity(0.1),
                          //         ),
                          //         child: Text(
                          //           "Resend OTP",
                          //           style: TextStyle(color: AppColors.white),
                          //         ),
                          //       ),
                          //   ],
                          // ),

                          // SizedBox(height: AppSizer.vertical30),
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
                  print(controller.emailController.text);
                  print(widget.email);
                  controller.otpVerification(
                      context, widget.email, AppRoutes.DOB_SCREEN);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
