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
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:google_sign_in/google_sign_in.dart';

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
      if (response['status'] == true) {
        print("***********     response ${response}");

        // setUser(newUser: User.fromJson(response['data'])); //  Set User Data
        await prefs.setToken(response['data']['token']); // Save Token
        await prefs.setUserId(response['data']['id']); //  Store User ID
        await prefs.setIsLoggedIn(true);

        // -- checking boolean hasHobbies
        final bool hasHobbies = response['data']['hasHobbies'] ?? false;

        log("--------------------HasHobbies $hasHobbies-------------------------");
        if (context.mounted) {
          if (hasHobbies) {
            context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
          } else {
            context.pushReplacement(AppRoutes.DOB_SCREEN);
          }
          clearControllers();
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

  // Updated googleSignInRequest method
  Future<void> googleSignInRequest(BuildContext context) async {
    try {
      context.loaderOverlay.show();
      await firebase_auth.FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();

      final GoogleSignIn _googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );

      // Sign in with Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null; // User canceled the sign-in
      }

      // Get authentication details
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Check if the idToken is available
      if (googleAuth.idToken == null) {
        return null; // ID Token is required for Firebase authentication
      }
      final String token = await FirebaseMessaging.instance.getToken() ?? '';
      log("---------------------------------------------");
      log("********** googleAuth.name is: ${googleUser!.displayName}");
      log("********** googleAuth.email is: ${googleUser.email}");
      log("********** googleAuth.id is: ${googleUser.id}");
      log("---------------------------------------------");
      log("********** device token  is: ${token}");
      log("---------------------------------------------");

      try {
        final body = {
          "firstName": googleUser.displayName!.split(' ').first,
          "lastName": googleUser.displayName!.split(' ').sublist(1).join(' '),
          "email": googleUser.email,
          "socialId": googleUser.id,
          "socialType": "google",
          "deviceToken": token,
        };

        final response = await authRepo.socialLogin(body);
        // print("***********    $response");
        if (response['status'] == true) {
          print("***********     response ${response}");

          // setUser(newUser: User.fromJson(response['data'])); //  Set User Data
          await prefs.setToken(response['data']['token']); // Save Token
          await prefs.setUserId(response['data']['id']); //  Store User ID
          await prefs.setIsLoggedIn(true);

          final bool hasHobbies = response['data']['hasHobbies'] ?? false;

          if (context.mounted) {
            if (hasHobbies) {
              context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
            } else {
              context.pushReplacement(AppRoutes.DOB_SCREEN);
            }
            clearControllers();
          }
        }
      } catch (error, stackTrace) {
        if (context.mounted) {
          log(".....error: ${error.toString()}");
          Fluttertoast.showToast(msg: error.toString());
        }
        ErrorHandler().onErrorHandler(error, stackTrace);
      }

      // Use GoogleAuthProvider to create credentials for Firebase
      // final firebase_auth.AuthCredential credential = firebase_auth.GoogleAuthProvider.credential(
      //   idToken: googleAuth.idToken,
      //   accessToken: googleAuth.accessToken, // accessToken is available here
      // );

      // Sign in to Firebase with the credentials
      // final firebase_auth.UserCredential userCredential = await firebase_auth.FirebaseAuth.instance.signInWithCredential(credential);

      // return userCredential.user;
    } catch (e) {
      log("********** Google Sign-In Error: $e");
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
