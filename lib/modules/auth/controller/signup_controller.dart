import 'dart:developer';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/controller/auth_controller.dart';
import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../../../data/datasources/local/user_prefrence.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/constants/enum.dart';
import '../../../utils/handler/error_handler.dart';
import '../model/user_model.dart';
import '../repo/auth_repo.dart';

class SignUpController extends GetxController {
  RxBool showPasswordField = false.obs;
  var isLoading = false.obs;

  final formKey = GlobalKey<FormState>();
  final AuthController authController = Get.put(AuthController());
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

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

    // final token = await firebaseMessaging.getToken();
    String? token;

// iOS needs APNs first
    if (Platform.isIOS) {
      String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
      if (apnsToken == null) {
        // Wait for APNs to be registered
        await Future.delayed(const Duration(seconds: 2));
        apnsToken = await FirebaseMessaging.instance.getAPNSToken();
      }
      print("📱 APNs Token: $apnsToken");
    }

// Now safely get FCM token
    token = await FirebaseMessaging.instance.getToken();
    print("🔥 FCM Token: $token");

    try {
      context.loaderOverlay.show();
      final body = {
        "email": emailController.text,
        "password": passwordController.text,
        "confirmPassword": confirmPasswordController.text,
        "deviceToken": token.toString(),
        // "referralCode": "28E8CA",
      };

      final response = await authRepo.signup(body);

      if (response['status'] == true) {
        // setUser(newUser: User.fromJson(response['data'])); //
        // Set User Data
        print("***********  Signup Api response $response");
        await prefs.setToken(response['data']['token']); // Save Token
        await prefs.setUserId(response['data']['id']); //  Store User ID
        if (context.mounted) {
          print("***********************************${emailController.text}");

          context.push(AppRoutes.emailVerificationScreen,
              extra: emailController.text);
        }
        AppSnackBar.showSnackbar(
          context: context,
          type: SnackbarType.success,
          title: "Signup Successfully",
          message: "Otp sent to your Email",
        );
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
