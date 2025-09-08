import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/auth/controller/auth_controller.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../data/datasources/local/user_prefrence.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/handler/error_handler.dart';
import '../../registrations/controller/reg_controller.dart';
import '../model/user_model.dart';
import '../repo/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:google_sign_in/google_sign_in.dart';

class SignInController extends GetxController {
  final AuthController authController = Get.put(AuthController());

  RxBool showPasswordField = false.obs;
  var isLoading = false.obs;

  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  final RegController userDetail = Get.put(RegController());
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

        final rawHobbies = response['data']['hasHobbies'];
        final rawOtpVerified = response['data']['isOtpVerified'];

        final bool hasHobbies = rawHobbies is bool
            ? rawHobbies
            : rawHobbies == true || rawHobbies == 1;
        final bool isOtpVerified = rawOtpVerified is bool
            ? rawOtpVerified
            : rawOtpVerified == true || rawOtpVerified == 1;

        log("hasHobbies: $hasHobbies (${rawHobbies.runtimeType})");
        log("isOtpVerified: $isOtpVerified (${rawOtpVerified.runtimeType})");

        print('*****************************$isOtpVerified');
        await prefs.setToken(response['data']['token']); // Save Token
        await prefs.setUserId(response['data']['id']); //  Store User ID
        log("--------------------HasHobbies $hasHobbies-------------------------");
        log("--------------------HasHobbies $isOtpVerified-------------------------");

        if (context.mounted) {
          // if (hasHobbies) {
          //   await prefs.setIsLoggedIn(true);
          //   context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
          // } else {
          //   context.push(AppRoutes.DOB_SCREEN);
          // }

          if (hasHobbies) {
            await prefs.setIsLoggedIn(true);
            context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
          } else {
            if (isOtpVerified) {
              context.push(AppRoutes.DOB_SCREEN);
            } else {
              authController.forgetPassword(context,
                  AppRoutes.emailVerificationScreen, emailController.text);
            }
          }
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

  Future<void> appleSignInRequrest(BuildContext context) async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      log("********** apple credential: ${credential}");
      log("********** apple userIdentifier: ${credential.userIdentifier}");
      log("********** apple email: ${credential.email}");
      log("********** apple givenName: ${credential.givenName}");
      log("********** apple familyName: ${credential.familyName}");
      log("********** apple authorizationCode: ${credential.authorizationCode}");
      log("********** apple identityToken: ${credential.identityToken}");
      log("********** apple state: ${credential.state}");
      // log("********** apple realUserStatus: ${credential.realUserStatus}");

      // final String token = await FirebaseMessaging.instance.getToken() ?? '';
      // log("********** device token  is: ${token}");
      // log("---------------------------------------------");
      // final firebase_auth.OAuthCredential oauthCredential = firebase_auth.OAuthProvider("apple.com").credential(
      //   idToken: credential.identityToken,
      //   accessToken: credential.authorizationCode,
      // );
      // final firebase_auth.UserCredential userCredential = await firebase_auth.FirebaseAuth.instance.signInWithCredential(oauthCredential);
      // final firebase_auth.User? user = userCredential.user;
      // log("********** firebase user displayName: ${user?.displayName}");
      // log("********** firebase user email: ${user?.email}");
      // log("********** firebase user uid: ${user?.uid}");
      // log("---------------------------------------------");
      // Use the credential to sign in to your backend
      // with your backend and get user details
      // final firebase_auth.User? currentUser = firebase_auth.FirebaseAuth.instance.currentUser;
      // log("********** currentUser displayName: ${currentUser?.displayName}");
      // log("********** currentUser email: ${currentUser?.email}");
      // log("********** currentUser uid: ${currentUser?.uid}");
      // log("---------------------------------------------");
      var firstName = credential.givenName ?? 'Apple User';
      var lastName = credential.familyName ?? '';
      try {
        final body = <String, String>{
          "firstName": firstName,
          "lastName": lastName,
          "email": credential.email ?? '',
          "socialId": credential.userIdentifier ?? '',
          "socialType": "apple",
          "deviceToken": "1234567890",
        };

        final response = await authRepo.socialLogin(body);
        // print("***********    $response");
        if (response['status'] == true) {
          print("***********     response ${response}");
          // setUser(newUser: User.fromJson(response['data'])); //  Set User Data
          // await prefs.setToken(response['data']['token']); // Save Token
          // await prefs.setUserId(response['data']['id']); //  Store User ID
          // await prefs.setIsLoggedIn(true);
          await prefs.setToken(response['data']['token']); // Save Token
          await prefs.setUserId(response['data']['id']); //  Store User ID
          final bool hasHobbies = response['data']['hasHobbies'] ?? false;
          if (context.mounted) {
            if (hasHobbies) {
              await prefs.setIsLoggedIn(true);
              context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
            } else {
              //  setUser(newUser: User.fromJson(response['data'])); //
              userDetail.firstNameController.text = firstName;
              userDetail.lastNameController.text = lastName;
              context.push(AppRoutes.DOB_SCREEN);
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
    } catch (e) {
      log("********** Apple Sign-In Error: $e");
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
      // final String token = await FirebaseMessaging.instance.getToken() ?? '';
      log("---------------------------------------------");
      log("********** googleAuth.name is: ${googleUser.displayName}");
      log("********** googleAuth.email is: ${googleUser.email}");
      log("********** googleAuth.id is: ${googleUser.id}");
      log("---------------------------------------------");
      //log("********** device token  is: ${token}");
      log("---------------------------------------------");
      var firstName = googleUser.displayName!.split(' ').first;
      var lastName = googleUser.displayName!.split(' ').sublist(1).join('');
      try {
        final body = {
          "firstName": firstName,
          "lastName": lastName,
          "email": googleUser.email,
          "socialId": googleUser.id,
          "socialType": "google",
          "deviceToken": "1234567890",
        };

        final response = await authRepo.socialLogin(body);
        // print("***********    $response");
        if (response['status'] == true) {
          print("***********     response ${response}");

          final bool hasHobbies = response['data']['hasHobbies'] ?? false;
          await prefs.setToken(response['data']['token']);
          await prefs.setUserId(response['data']['id']);
          if (context.mounted) {
            if (hasHobbies) {
              // Save Token
              //  Store User ID
              prefs.setIsLoggedIn(true);
              context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
            } else {
              //  setUser(newUser: User.fromJson(response['data'])); //
              userDetail.firstNameController.text = firstName;
              userDetail.lastNameController.text = lastName;

              context.push(AppRoutes.DOB_SCREEN);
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
