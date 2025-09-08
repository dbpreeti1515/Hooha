// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooha/utils/common/custom_app_bar.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';
// import 'package:hooha/validator/validator.dart';
// import '../../../../routes/app_pages.dart';
// import '../../../../utils/common/custom_elevated_button.dart';
// import '../../../../utils/common/my_text_field.dart';
// import '../../../../utils/constants/app_colors.dart';
// import '../../../../utils/constants/app_images.dart';
// import '../../../../utils/constants/app_sizer.dart'; // Import AppSizer
// import '../../../../utils/constants/app_text.dart';
// import '../../../../utils/customTexts/my_text.dart';
// import '../../controller/auth_controller.dart'; // Import AppSvg for lock icon

// class ForgetPasswordScreen extends StatefulWidget {
//   final String email; // <-- email passed from SignInScreen

//   const ForgetPasswordScreen({super.key, required this.email});

//   @override
//   State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
// }

// class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
//   final formKey = GlobalKey<FormState>();
//   final AuthController forgetPasswordController = Get.put(AuthController());

//   @override
//   void initState() {
//     super.initState();
//     // Pre-fill the email field with the value received
//     forgetPasswordController.emailController.text = widget.email;
//   }

//   @override
//   Widget build(BuildContext context) {
//     var width = AppSizer.width;

//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: CustomAppBar(title: '', context: context, isBackIcon: false),
//       body: Stack(
//         children: [
//           // Main content
//           SingleChildScrollView(
//             child: Center(
//               child: SizedBox(
//                 width: width * 0.9,
//                 child: Form(
//                   key: formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Title + Icon
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           MyMarkoOneText(
//                             text: "Forget password?",
//                             fontSize: AppSizer.fontSize20,
//                             color: AppColors.white,
//                           ),
//                           Image.asset(AppImages.lock, width: width * 0.08),
//                         ],
//                       ),
//                       SizedBox(height: AppSizer.vertical10),

//                       MySFText(
//                         text:
//                             "Let’s create a new one and make your account secure again.",
//                         fontSize: AppSizer.fontSize14,
//                         color: AppColors.white,
//                       ),
//                       SizedBox(height: AppSizer.vertical20),

//                       // Email field (already pre-filled)
//                       MyTextFiled(
//                         controller: forgetPasswordController.emailController,
//                         hintText: "Your email address",
//                         title: "Email address",
//                         validator: (value) {
//                           return Validator.validateEmail(value);
//                         },
//                       ),

//                       SizedBox(height: AppSizer.vertical10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           MySubheadingText(
//                             text: AppText.rememberPassword,
//                             fontSize: AppSizer.fontSize14,
//                             color: AppColors.white,
//                           ),
//                           InkWell(
//                             onTap: () {
//                               context.push(AppRoutes.SIGNIN_SCREEN);
//                             },
//                             child: MySFText(
//                               text: AppText.signIn,
//                               fontSize: AppSizer.fontSize14,
//                               color: AppColors.pink,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // Button at bottom
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Padding(
//               padding: EdgeInsets.only(
//                 bottom: AppSizer.vertical30,
//                 left: AppSizer.horizontal15,
//                 right: AppSizer.horizontal15,
//               ),
//               child: CustomElevatedButton(
//                 text: "Send Code",
//                 onPressed: () {
//                   if (formKey.currentState!.validate()) {
//                     forgetPasswordController.forgetPassword(
//                         context,
//                         AppRoutes.CREATE_PASSWORD_SCREEN,
//                         forgetPasswordController.emailController.text.trim());
//                   }
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/validator/validator.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/common/my_text_field.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizer.dart'; // Import AppSizer
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/auth_controller.dart'; // Import AppSvg for lock icon

class ForgetPasswordScreen extends StatefulWidget {
  final String email; // <-- email passed from SignInScreen

  const ForgetPasswordScreen({super.key, required this.email});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final AuthController forgetPasswordController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    // Pre-fill the email field with the value received
    forgetPasswordController.emailController.text = widget.email;
  }

  @override
  Widget build(BuildContext context) {
    var width = AppSizer.width;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: '', context: context, isBackIcon: false),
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
                      // Title + Icon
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

                      MySFText(
                        text:
                            "Let’s create a new one and make your account secure again.",
                        fontSize: AppSizer.fontSize14,
                        color: AppColors.white,
                      ),
                      SizedBox(height: AppSizer.vertical20),

                      // Email field (already pre-filled)
                      MyTextFiled(
                        controller: forgetPasswordController.emailController,
                        hintText: "Your email address",
                        title: "Email address",
                        validator: (value) {
                          return Validator.validateEmail(value);
                        },
                      ),

                      SizedBox(height: AppSizer.vertical10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MySubheadingText(
                            text: AppText.rememberPassword,
                            fontSize: AppSizer.fontSize14,
                            color: AppColors.white,
                          ),
                          InkWell(
                            onTap: () {
                              context.go(AppRoutes.SIGNIN_SCREEN);
                            },
                            child: MySFText(
                              text: AppText.signIn,
                              fontSize: AppSizer.fontSize14,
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
          ),

          // Button at bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: AppSizer.vertical30,
                left: AppSizer.horizontal15,
                right: AppSizer.horizontal15,
              ),
              child: CustomElevatedButton(
                text: "Send Code",
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    forgetPasswordController.forgetPassword(
                        context,
                        AppRoutes.CREATE_PASSWORD_SCREEN,
                        forgetPasswordController.emailController.text.trim());
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
