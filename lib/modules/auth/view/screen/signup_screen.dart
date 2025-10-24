import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; 
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/controller/auth_controller.dart';
import 'package:hooha/modules/auth/controller/signup_controller.dart';
import 'package:hooha/modules/profile/controller/cms_controller.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:video_player/video_player.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/common/my_text_field.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../../../validator/validator.dart';
import '../../controller/signin_controller.dart';
import '../../../../utils/constants/app_sizer.dart';

class SignUpScreen extends StatefulWidget {
  final String email;

  const SignUpScreen({super.key, required this.email});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late VideoPlayerController _controller;
  final SignInController signInController = Get.put(SignInController());
  final SignUpController signupController = Get.put(SignUpController());
  final AuthController authController = Get.put(AuthController());
  final formKey = GlobalKey<FormState>();

  final CmsController cmsController = Get.put(CmsController());

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/video/cosmos.mp4')
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true); // Loop the video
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
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SizedBox(
          height: height,
          child: Stack(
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
                                AppSizer.vertical5), // Use AppSizer for spacing
          
                        // App logo
                        SvgPicture.asset('assets/svgs/logo_svg.svg',),
                             // Update with your provided image path
          
                        SizedBox(height: AppSizer.vertical10),
          
                        MySFText(
                          fontSize:
                              AppSizer.fontSize20, // Use AppSizer for font size
                          text: AppText.signUp,
                          color: AppColors.white,
                        ),
                        SizedBox(height: AppSizer.vertical10),
                        Form(
                          key: formKey,
                          child: Column(
                            children: [
                              MyTextFiled(
                                controller: signupController.emailController,
                                hintText: AppText.emailOrContact,
                                title: 'Email address',
                                onTap: () {
                                  signupController.showPasswordField.value = true;
                                },
                                validator: (value) {
                                  return Validator.isEmailValid(value: value);
                                },
                              ),
                              SizedBox(height: AppSizer.vertical10),
                              MyTextFiled(
                                controller: signupController.passwordController,
                                hintText: AppText.password,
                                isPassword: true,
                                title: "Password",
                                onTap: () {
                                  signupController.showPasswordField.value = true;
                                },
                                validator: (value) {
                                  return Validator.isPasswordValid(value: value);
                                },
                              ),
                              SizedBox(height: AppSizer.vertical10),
                              MyTextFiled(
                                controller:
                                    signupController.confirmPasswordController,
                                hintText: AppText.password,
                                isPassword: true,
                                title: "Confirm Password",
                                onTap: () {
                                  signupController.showPasswordField.value = true;
                                },
                                validator: (value) {
                                  return Validator.isConfirmPasswordValid(
                                      value: value,
                                      password: signupController
                                          .passwordController.text);
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: AppSizer.vertical20),
                        // Sign In button
                        Obx(
                          () => CustomElevatedButton(
                              isLoading: signupController.isLoading.value,
                              text: "Sign up",
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  signupController.signup(context);
                                }
                                print("Sign up pressed");
                                // context.push(AppRoutes.DATE_OF_BIRTH_SCREEN);
                              }),
                        ),
          
                        SizedBox(height: AppSizer.vertical5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MySubheadingText(
                              text: AppText.alreadyMember,
                              fontSize: AppSizer
                                  .fontSize14, // Use AppSizer for font size
                              color: AppColors.white,
                            ),
                            InkWell(
                              onTap: () {
                                context.go(AppRoutes.SIGNIN_SCREEN);
                                Get.delete<SignUpController>();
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
                        SizedBox(height: AppSizer.vertical10),
          
                        Platform.isAndroid
                            ? SizedBox.shrink()
                            : SignInWithAppleButton(
                                onPressed: () async {
                                  await signInController
                                      .appleSignInRequrest(context);
                                },
                                style: SignInWithAppleButtonStyle.white,
                                height: height * 0.05,
                              ),
          
                        SizedBox(height: AppSizer.vertical10),
          
                        GestureDetector(
                          onTap: () {
                            log("************ Google sign-in clicked");
                            signInController.googleSignInRequest(context);
                          },
                          child: Container(
                            width: width,
                            height: height * 0.048,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(width * 0.02),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  'assets/svgs/ic_google.svg',
                                  height: height * 0.035,
                                ),
                                SizedBox(width: AppSizer.horizontal10),
                                MySFText(
                                  text: "Sign in with Google",
                                  fontSize: AppSizer.fontSize17,
                                  color: AppColors.black,
                                ),
                                SizedBox(width: AppSizer.horizontal10),
                              ],
                            ),
                          ),
                        ),
          
                        SizedBox(
                          height: height * 0.021,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
