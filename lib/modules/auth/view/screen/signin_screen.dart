/** WORKING FINE WITHOUT VIDEO BG*/
// class SignInScreen extends GetView<SignInController> {
//   const SignInScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // Get height and width from AppSizer instead of MediaQuery
//     var height = AppSizer.height;
//     var width = AppSizer.width;
//     final SignInController signInController = Get.put(SignInController());
//
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: Colors.black,
//         body: SingleChildScrollView(
//           child: Center(
//             child: SizedBox(
//               width: width * 0.9,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   SizedBox(height: AppSizer.vertical20), // Use AppSizer for spacing
//
//                   // App logo
//                   Image.asset('assets/images/logo.png', width: width * 0.4),  // Update with your provided image path
//
//                   SizedBox(height: AppSizer.vertical10),
//
//                   MySFText(
//                     fontSize: AppSizer.fontSize20,  // Use AppSizer for font size
//                     text: AppText.signIn,
//                     color: AppColors.white,
//                   ),
//                   SizedBox(height: AppSizer.vertical10),
//                   Form(
//                     key: controller.formKey,
//                     child: Column(
//                       children: [
//                         MyTextFiled(
//                           controller: signInController.emailController,
//                           hintText: AppText.emailOrContact,
//                           title: 'Email address',
//                           onTap: () {
//                             signInController.showPasswordField.value = true;
//                           },
//                           validator: (value) {
//                             return Validator.isEmailValid(value: value);
//                           },
//                         ),
//                         SizedBox(height: AppSizer.vertical20),
//                         Row(
//                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                            children: [
//                              Padding(
//                                padding: const EdgeInsets.only(left : 5  ),
//                                child: MySFText(
//                                  fontSize: AppSizer.fontSize14,  // Use AppSizer for font size
//                                  text: AppText.password,
//                                  color: AppColors.white,
//                                ),
//                              ),
//                              MySFText(
//                                fontSize: AppSizer.fontSize14,  // Use AppSizer for font size
//                                text: AppText.forgotPassword,
//                                color: AppColors.primary,
//                              ),
//
//                            ],
//                         ),
//                         SizedBox(height: AppSizer.vertical5),
//                         MyTextFiled(
//                           controller: signInController.passwordController,
//                           hintText: AppText.password,
//                           onTap: () {
//                             signInController.showPasswordField.value = true;
//                           },
//                           validator: (value) {
//                             return Validator.isPasswordValid(value: value);
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: AppSizer.vertical20),
//                   // Sign In button
//                   Obx(
//                         () => CustomElevatedButton(
//                       isLoading: signInController.isLoading.value,
//                       text: AppText.signIn,
//                       onPressed: () {
//                         if (signInController.formKey.currentState!.validate()) {
//                           // Handle login logic here
//                         }
//                       },
//                     ),
//                   ),
//                   SizedBox(height: AppSizer.vertical5),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       MySubheadingText(
//                         text: AppText.newHere,
//                         fontSize: AppSizer.fontSize13,  // Use AppSizer for font size
//                         color: AppColors.white,
//                       ),
//                       InkWell(
//                         onTap: () {
//                           // Navigate to SignUp screen
//                         },
//                         child: MySFText(
//                           text: AppText.signUp,
//                           fontSize: AppSizer.fontSize13,  // Use AppSizer for font size
//                           color: AppColors.pink,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: AppSizer.vertical20),
//
//                   MySFText(
//                     text: AppText.continueWith,
//                     fontSize: AppSizer.fontSize13,  // Use AppSizer for font size
//                     color: AppColors.white,
//                   ),
//                   SizedBox(height: AppSizer.vertical5),
//                   // Social Media Buttons (Apple, Google)
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           // Handle Google sign-in
//                         },
//                         child: SvgPicture.asset(
//                           'assets/svgs/ic_google.svg', // Google icon path
//                           width: width * 0.05,
//                           height: height * 0.04,
//                         ),
//                       ),
//                       SizedBox(width: AppSizer.horizontal20),
//                       GestureDetector(
//                         onTap: () {
//                           // Handle Apple sign-in
//                         },
//                         child: SvgPicture.asset(
//                           'assets/svgs/ic_apple.svg', // Apple icon path
//                           width: width * 0.05,
//                           height: height * 0.04,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart'; // Import video player package
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/common/my_text_field.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../../../validator/validator.dart';
import '../../controller/signin_controller.dart';
import '../../../../utils/constants/app_sizer.dart'; // Import AppSizer
import 'package:go_router/go_router.dart';
import '../../../../routes/app_pages.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller =
        VideoPlayerController.asset('assets/video/cosmos.mp4') // Video path
          ..initialize().then((_) {
            setState(() {});
            _controller.play();
            _controller.setLooping(true);
          });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get height and width from AppSizer
    var height = AppSizer.height;
    var width = AppSizer.width;
    final SignInController signInController = Get.put(SignInController());
    final formKey = GlobalKey<FormState>();

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            // Video background at the bottom of the screen
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                width: width,
                height: height * 0.25, // Adjust the height for the video
                child: _controller.value.isInitialized
                    ? FittedBox(
                        fit: BoxFit.cover,
                        child: SizedBox(
                          height: _controller.value.size.height,
                          width: _controller.value.size.width,
                          child: VideoPlayer(_controller),
                        ),
                      )
                    : Container(),
              ),
            ),

            // Main content above the video
            SingleChildScrollView(
              child: Center(
                child: SizedBox(
                  width: width * 0.9,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                          height:
                              AppSizer.vertical20), // Use AppSizer for spacing

                      // App logo
                      Image.asset('assets/images/logo.png',
                          width: width *
                              0.4), // Update with your provided image path

                      SizedBox(height: AppSizer.vertical10),

                      MySFText(
                        fontSize:
                            AppSizer.fontSize20, // Use AppSizer for font size
                        text: AppText.signIn,
                        color: AppColors.white,
                      ),
                      SizedBox(height: AppSizer.vertical10),
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            MyTextFiled(
                              controller: signInController.emailController,
                              hintText: AppText.emailOrContact,
                              title: 'Email address',
                              onTap: () {
                                signInController.showPasswordField.value = true;
                              },
                              validator: (value) {
                                return Validator.isEmailValid(value: value);
                              },
                            ),
                            SizedBox(height: AppSizer.vertical20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: MySFText(
                                    fontSize: AppSizer
                                        .fontSize14, // Use AppSizer for font size
                                    text: AppText.password,
                                    color: AppColors.white,
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    final email = signInController
                                        .emailController.text
                                        .trim();

                                    context.push(
                                        AppRoutes.FORGET_PASSWORD_SCREEN,
                                        extra: {"email": email});
                                  },
                                  child: MySFText(
                                    fontSize: AppSizer
                                        .fontSize14, // Use AppSizer for font size
                                    text: AppText.forgotPassword,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: AppSizer.vertical5),
                            MyTextFiled(
                              controller: signInController.passwordController,
                              hintText: AppText.password,
                              isPassword: true,
                              onTap: () {
                                signInController.showPasswordField.value = true;
                              },
                              validator: (value) {
                                return Validator.isPasswordValid(value: value);
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSizer.vertical20),
                      // Sign In button
                      Obx(
                        () => CustomElevatedButton(
                          isLoading: signInController.isLoading.value,
                          text: AppText.signIn,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              signInController.login(context);
                            }
                          },
                        ),
                      ),
                      SizedBox(height: AppSizer.vertical5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MySubheadingText(
                            text: AppText.newHere,
                            fontSize: AppSizer
                                .fontSize14, // Use AppSizer for font size
                            color: AppColors.white,
                          ),
                          InkWell(
                            onTap: () {
                              context.push(
                                AppRoutes.SIGNUP_SCREEN,
                              );
                            },
                            child: MySFText(
                              text: AppText.signUp,
                              fontSize: AppSizer
                                  .fontSize14, // Use AppSizer for font size
                              color: AppColors.pink,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizer.vertical20),

                      MySFText(
                        text: AppText.continueWith,
                        fontSize:
                            AppSizer.fontSize13, // Use AppSizer for font size
                        color: AppColors.white,
                      ),
                      SizedBox(height: AppSizer.vertical5),
                      // Social Media Buttons (Apple, Google)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              log("************ Google sign-in clicked");
                              signInController.googleSignInRequest(context);
                            },
                            child: SvgPicture.asset(
                              'assets/svgs/ic_google.svg', // Google icon path
                              width: width * 0.05,
                              height: height * 0.04,
                            ),
                          ),
                          SizedBox(width: AppSizer.horizontal20),
                          GestureDetector(
                            onTap: () {
                              // Handle Apple sign-in
                              log("************ Apple sign-in clicked");
                              signInController.appleSignInRequrest(context);
                            },
                            child: SvgPicture.asset(
                              'assets/svgs/ic_apple.svg', // Apple icon path
                              width: width * 0.05,
                              height: height * 0.04,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: height * 0.1,
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
