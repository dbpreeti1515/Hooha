import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/controller/signup_controller.dart';
import 'package:hooha/modules/auth/repo/auth_repo.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:fluttertoast/fluttertoast.dart';
class AuthController extends GetxController {
  late final SignUpController signUpController;
  AuthController() {
    if (Get.isRegistered<SignUpController>()) {
      signUpController = Get.find<SignUpController>();
    }
  }
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  // RESET PASSWORD
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController newConfirmPasswordController = TextEditingController();
  var isLoading = false.obs;
  final authRepo = AuthRepo();
  Future<void> forgetPassword( BuildContext context, String nextRoute, String email) async {
    context.loaderOverlay.show();
    try {
      final body = {
        "email": email,
      };
      print('Email address **********************$email');
      final response = await authRepo.forgetPassword(body);
      print("-----------forget password response: $response");
      if (response['status'] == true) {
        if (context.mounted) {
          context.push(nextRoute, extra: email);
          Fluttertoast.showToast(msg: response['message']);
        }
      }
    } catch (error) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: error.toString());
      }
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  Future<void> otpVerification(
      BuildContext context, String email, String nextRoute) async {
    // Show loader
    context.loaderOverlay.show();
    try {
      final body = {
        "email": email,
        "otp": otpController.text,
      };
      final response = await authRepo.otpVerification(body);
      print("-----------forget password response: $response");
      if (response['status'] == true) {
        otpController.clear();
        if (context.mounted) {
          context.go(nextRoute);
          Fluttertoast.showToast(msg: response['message']);
        }
      }
    } catch (error) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: error.toString());
      }
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }
  Future<void> forgetPasswordOtpVerification(
      BuildContext context, String email, String nextRoute) async {
    // Show loader
    context.loaderOverlay.show();
    try {
      final body = {
        "email": email,
        "otp": otpController.text,
      };

      final response = await authRepo.forgetPasswordOtpVerification(body);

      print("-----------forget password response: $response");
      if (response['status'] == true) {
        otpController.clear();
        if (context.mounted) {
          context.go(nextRoute);
          Fluttertoast.showToast(msg: response['message']);
        }
      }
    } catch (error) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: error.toString());
      }
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }
  Future<void> resetPassword(BuildContext context) async {
    // Show loader
    context.loaderOverlay.show();
    try {
      final body = {
        "email": emailController.text,
        "password": newPasswordController.text,
        "confirmPassword": newConfirmPasswordController.text,
      };
      final response = await authRepo.resetPassword(body);
      print("-----------forget password response: $response");
      if (response['status'] == true) {
        // Navigate to reset password screen
        if (context.mounted) {
          context.pushReplacement(AppRoutes.PASSWORD_CHANGED_SCREEN);
          // Fluttertoast.showToast(msg: response['message']);
        }
      }
    } catch (error) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: error.toString());
      }
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  // Resend OTP for email verification (doesn't navigate)
  Future<void> resendOtp(BuildContext context, String email) async {
    context.loaderOverlay.show();
    try {
      final body = {
        "email": email,
      };
      print('Resending OTP to email: $email');
      final response = await authRepo.forgetPassword(body);
      print("-----------resend OTP response: $response");
      if (response['status'] == true) {
        if (context.mounted) {
          Fluttertoast.showToast(msg: response['message'] ?? 'OTP sent successfully');
        }
      }
    } catch (error) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: error.toString());
      }
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }
}