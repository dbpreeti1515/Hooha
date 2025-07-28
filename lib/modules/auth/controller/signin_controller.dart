import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../../data/datasources/local/user_prefrence.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/handler/error_handler.dart';
import '../model/user_model.dart';
import '../repo/auth_repo.dart';

class SignInController extends GetxController {
  RxBool showPasswordField = false.obs;
  var isLoading = false.obs;


  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  // User & prefs
  final prefs = UserPreferences();
  final authRepo = AuthRepo();
  final _user = User.empty().obs;
  User get user => _user.value;

  /// Clear all the controllers
  void clearControllers() {
    passwordController.clear();
    emailController.clear();
  }

  Future<void> login(BuildContext context) async {
    // Show loader
    context.loaderOverlay.show();

    final token = "token@123";

    try {
      context.loaderOverlay.show();
      final body = {
        "email": emailController.text,
        "password": passwordController.text,
        "deviceToken": token.toString(),
      };

      final response = await authRepo.login(body);
      // print("***********    $response");
      if(response['status']==true){
        print("***********     response ${response}");
        // setUser(newUser: User.fromJson(response['data'])); //  Set User Data
        await prefs.setToken(response['data']['token']); // Save Token
        await prefs.setUserId(response['data']['id']); //  Store User ID
        await prefs.setIsLoggedIn(true);
        if (context.mounted) {
          context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
          emailController.clear();
          passwordController.clear();
        }
      }
    } catch (error, stackTrace) {
      if (context.mounted) {
        log(".....error: ${error.toString()}");
        Fluttertoast.showToast(msg: error.toString());
      }
      ErrorHandler().onErrorHandler(error, stackTrace);
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

}

class ForgotPasswordController extends GetxController {
  final mailFormKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
}

class NewPasswordController extends GetxController {
  final passFormKey = GlobalKey<FormState>();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  RxBool logMeOut = false.obs;

  void toggleLogMeOut(bool? value) {
    logMeOut.toggle();
  }
}