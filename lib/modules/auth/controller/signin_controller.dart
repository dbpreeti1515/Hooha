import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/meta_sdk/meta_sdk_service.dart';
import 'package:hooha/modules/auth/controller/auth_controller.dart';
import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
import 'package:hooha/utils/constants/enum.dart';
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
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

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
      print("********  TRY  **** Sign in button clicked");
      context.loaderOverlay.show();
      final body = {
        "email": emailController.text,
        "password": passwordController.text,
        "deviceToken": token.toString(),
      };

      final response = await authRepo.login(body);
      // print("***********    $response");
      if (response['status'] == true) {
        print("***********     response $response");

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

        log("token---- ${prefs.getToken()}");

        if (context.mounted) {
             print("********  Context mounted  **** ");
          if (hasHobbies) {
            await prefs.setIsLoggedIn(true);
            Get.delete<SignInController>();
            context.go(AppRoutes.DASHBOARD_VIEW);
          } else {
            if (isOtpVerified) {
              context.go(AppRoutes.DOB_SCREEN);
            } else {
              if (context.mounted) {
                context.push(AppRoutes.emailVerificationScreen,
                    extra: emailController.text);
              }
              AppSnackBar.showSnackbar(
                  context: context,
                  type: SnackbarType.success,
                  title: "Sign In Successfully",
                  message: "Otp sent to your Email");
              // authController.forgetPassword(context,
              //     AppRoutes.emailVerificationScreen, emailController.text);
            }
          }
        }
      }
    } catch (error, stackTrace) {
      log(".....error: ${error.toString()}");
      Fluttertoast.showToast(msg: error.toString());
      ErrorHandler().onErrorHandler(error, stackTrace);
    } finally {
             print("********  Finally  **** ");
      context.loaderOverlay.hide();
    }
  }

  String? extractEmailFromIdentityToken(String? identityToken) {
  if (identityToken == null) return null;
  try {
    final parts = identityToken.split('.');
    if (parts.length != 3) return null;
    final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
    final data = jsonDecode(payload);
    print("********** apple email: ${data['email']}");
    return data['email'];
  } catch (_) {
    return null;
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

      log("********** apple credential: $credential");
      log("********** apple userIdentifier: ${credential.userIdentifier}");
      log("********** apple email: ${credential.email}");
      log("********** apple givenName: ${credential.givenName}");
      log("********** apple familyName: ${credential.familyName}");
      log("********** apple authorizationCode: ${credential.authorizationCode}");
      log("********** apple identityToken: ${credential.identityToken}");
      log("********** apple state: ${credential.state}");

      var email = extractEmailFromIdentityToken(credential.identityToken);
      print("********** apple email from identity token: $email");

      var firstName = credential.givenName ?? '';
      var lastName = credential.familyName ?? '';
      try {
        final body = <String, String>{
          "firstName": firstName,
          "lastName": lastName,
          "email": email.toString(),
          "socialId": credential.userIdentifier ?? '',
          "socialType": "apple",
          "deviceToken": token.toString(),
        };

        print("***********     body $body");

        final response = await authRepo.socialLogin(body);
        // print("***********    $response");
        if (response['status'] == true) {
          print("***********     response $response");
          // setUser(newUser: User.fromJson(response['data'])); //  Set User Data
          // await prefs.setToken(response['data']['token']); // Save Token
          // await prefs.setUserId(response['data']['id']); //  Store User ID
          // await prefs.setIsLoggedIn(true);
          await prefs.setToken(response['data']['token']);
          await prefs.setUserId(response['data']['id']);
          final bool hasHobbies = response['data']['hasHobbies'] ?? false;
          if (context.mounted) {
            if (hasHobbies) {
              await prefs.setIsLoggedIn(true);
              context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
            } else {
              //  setUser(newUser: User.fromJson(response['data'])); //
              userDetail.firstNameController.text = firstName;
              userDetail.lastNameController.text = lastName;
              userDetail.isSocialLogin.value = true;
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
    } catch (e, s) {
      log("********** Apple Sign-In Error: $e");
      log("********** Apple Sign-In Error StackTrace: $s");
    }
  }

  // Updated googleSignInRequest method
  Future<void> googleSignInRequest(BuildContext context) async {
    try {
      context.loaderOverlay.show();
      await firebase_auth.FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();

      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );

      // Sign in with Google
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        return; // User canceled the sign-in
      }

      // Get authentication details
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Check if the idToken is available
      if (googleAuth.idToken == null) {
        return; // ID Token is required for Firebase authentication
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

      log("***0******* firstName is: $firstName");
      log("****111111****** lastName is: $lastName");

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
        final body = {
          "firstName": firstName,
          "lastName": lastName,
          "email": googleUser.email,
          "socialId": googleUser.id,
          "socialType": "google",
          "deviceToken": token.toString(),
        };

        log("******************* body: $body");
        final response = await authRepo.socialLogin(body);
        if (response['status'] == true) {
          print("***********     response $response");

          final bool hasHobbies = response['data']['hasHobbies'] ?? false;
          await prefs.setToken(response['data']['token']);
          await prefs.setUserId(response['data']['id']);
          if (context.mounted) {
            if (hasHobbies) {
              print("********** hasHobbies is: $hasHobbies");
              // Save Token
              //  Store User ID
              prefs.setIsLoggedIn(true);

              // Log Meta event
              MetaSdkService.logRegistration(method: "google"); 
              context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
              await MetaSdkService.flushEvents(); 
            } else {
              //  setUser(newUser: User.fromJson(response['data'])); //
              userDetail.firstNameController.text = firstName;
              userDetail.lastNameController.text = lastName;
              userDetail.isSocialLogin.value = true;
              context.push(AppRoutes.DOB_SCREEN);
            }
            clearControllers();
          }
        }
      } catch (error, stackTrace) {
        if (context.mounted) {
          log("******************* stackTrace: $stackTrace");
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
