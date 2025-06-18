import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../repository/auth_repository.dart';

class SignInController extends GetxController {
  RxBool showPasswordField = false.obs;
  var isLoading = false.obs;

  final formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();


  /// Clear all the controllers
  void clearControllers() {
    passwordController.clear();
    emailController.clear();
  }

  // login with email & password
  // Future<void> loginWithEmailPassword(String email, String password) async {
  //   try {
  //     isLoading.value = true;
  //     final user = await FirebaseAuthService().loginWithEmailPassword(email: email, password: password);
  //
  //     if(user != null) {
  //       isLoading.value = false;
  //     }
  //   }
  //
  //   catch (e) {
  //     isLoading.value = false;
  //   }
  // }

  void login(GoRouter router) {
    isLoading.value = true;
    FirebaseAuthService().loginWithEmail(emailController.text, passwordController.text, router).then((value) {
      isLoading.value = false;
    }).onError((error, stackTrace) {
      isLoading.value = false;
      // MySnackBar.showError(message: error.toString());
      print('------------${error.toString()}');
    });
    clearControllers();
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