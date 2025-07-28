import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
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

class SignUpController extends GetxController {
  RxBool showPasswordField = false.obs;
  var isLoading = false.obs;

  final formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  // User & prefs
  final prefs = UserPreferences();
  final authRepo = AuthRepo();
  final _user = User.empty().obs;
  User get user => _user.value;

  /// Clear all the controllers
  void clearControllers() {
    passwordController.clear();
    confirmPasswordController.clear();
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

  Future<void> signup(BuildContext context) async {
    // Show loader
    context.loaderOverlay.show();

    // final token = await FirebaseMessaging.instance.getToken();

    try {
      context.loaderOverlay.show();
      final body = {
        "email": emailController.text,
        "password": passwordController.text,
        "confirmPassword": confirmPasswordController.text,
        "deviceToken": "123456",
        "referralCode": "28E8CA",
      };

      final response = await authRepo.signup(body);

      if(response != null && response['status']==true){
        // setUser(newUser: User.fromJson(response['data'])); //  Set User Data
        await prefs.setToken(response['data']['token']); // Save Token
        await prefs.setUserId(response['data']['id']); //  Store User ID
        await prefs.setIsLoggedIn(true);
        if (context.mounted) {
          context.go(AppRoutes.DOB_SCREEN);
        }
      }
      else if(response != null && response['status']==false){
          Fluttertoast.showToast(msg: response["message"] ?? "Something went wrong");
      }
      emailController.clear();
      passwordController.clear();
      confirmPasswordController.clear();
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

  // void setUser(
  //     {User? newUser,
  //       String? profileImage,
  //       String? firstName,
  //       String? lastName,
  //       String? phoneNumber}) async {
  //   if (newUser != null) {
  //     // If a full user object is provided, replace the user
  //     _user.value = newUser;
  //     await prefs.setUserData(
  //         newUser.toJson()); //  Store full user data in SharedPreferences
  //   } else {
  //     // If specific fields are provided, update only those fields
  //     _user.update((user) {
  //       if (user != null) {
  //         if (profileImage != null) user.profileImage = profileImage;
  //         if (firstName != null) user.name = firstName;
  //         if (phoneNumber != null) user.mobileNumber = phoneNumber;
  //       }
  //     });
  //   }
  //   _user.refresh(); // Ensure UI updates
  // }


}
