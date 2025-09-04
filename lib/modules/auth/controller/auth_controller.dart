import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/controller/signup_controller.dart';
import 'package:hooha/modules/auth/repo/auth_repo.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AuthController extends GetxController {
  final SignUpController signUpController = Get.put(SignUpController());
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  // RESET PASSWORD
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController newConfirmPasswordController = TextEditingController();

  var isLoading = false.obs;
  final authRepo = AuthRepo();

  // Future<void> forgetPassword(BuildContext context) async {
  //   // Show loader
  //   context.loaderOverlay.show();
  //   try {
  //     final body = {
  //       "email": emailController.text,
  //     };

  //     final response = await authRepo.forgetPassword(body);

  //     print("-----------forget password response: $response");
  //     if (response['status'] == true) {
  //       // Navigate to reset password screen
  //       if (context.mounted) {
  //         context.push(AppRoutes.CONFIRM_EMAIL_SCREEN,
  //             extra: emailController.text);
  //         Fluttertoast.showToast(msg: response['message']);
  //       }
  //     }
  //   } catch (error) {
  //     if (context.mounted) {
  //       Fluttertoast.showToast(msg: error.toString());
  //     }
  //   } finally {
  //     if (context.mounted) context.loaderOverlay.hide();
  //   }
  // }

  Future<void> forgetPassword(
      BuildContext context, String nextRoute, String email) async {
    context.loaderOverlay.show();
    try {
      final body = {
        "email": email,
      };

      final response = await authRepo.forgetPassword(body);

      print("-----------forget password response: $response");
      if (response['status'] == true) {
        if (context.mounted) {
          context.push(nextRoute, extra: emailController.text.trim());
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

  Future<void> otpVerification(BuildContext context) async {
    // Show loader
    context.loaderOverlay.show();
    try {
      final body = {
        "email": emailController.text,
        "otp": otpController.text,
      };

      final response = await authRepo.otpVerification(body);

      print("-----------forget password response: $response");
      if (response['status'] == true) {
        // Navigate to reset password screen
        if (context.mounted) {
          context.pushReplacement(AppRoutes.RESET_PASSWORD_SCREEN);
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

// Future<void> resetPassword(BuildContext context,) async {
  //   // Show loader
  //   context.loaderOverlay.show();
  //   final resetToken = "token@123";
  //   try {
  //     final body = {
  //       "token": resetToken,
  //       "password": passwordController.text,
  //       "confirmPassword": confirmPasswordController.text,
  //     };
  //
  //     final response = await authRepo.forgetPassword(body);
  //
  //     if (response != null && response['status'] == true) {
  //       // Navigate to password changed screen
  //       if (context.mounted) {
  //         passwordController.clear();
  //         confirmPasswordController.clear();
  //         context.go(AppRoutes.PASSWORD_CHANGED_SCREEN);
  //         Fluttertoast.showToast(msg: response['message']);
  //       }
  //     } else {
  //       if (context.mounted) {
  //         Fluttertoast.showToast(msg: response['message']);
  //       }
  //     }
  //   } catch (error) {
  //     if (context.mounted) {
  //       Fluttertoast.showToast(msg: error.toString());
  //     }
  //   } finally {
  //     if (context.mounted) context.loaderOverlay.hide();
  //   }
  // }
}
