import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/modules/profile/models/privacy_policy_model.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SettingScreenController extends GetxController {
  // ------------------------- Rx Variables ------------------------
  RxBool isLoading = false.obs;
  var privacyPolicyTitle = "".obs;
  var privacyPolicyDescription = "".obs;
  var privacyPolicycreatedAt = "".obs;

  // ----------------------- dependency Injection---------------------
  final ProfileRepo profileRepo = ProfileRepo();
  final UserPreferences prefs = UserPreferences();

  // -------------------------Api Functions ------------------------

  Future<void> logOutAccount(BuildContext context) async {
    try {
      context.loaderOverlay.show();
      final response = await profileRepo.logOut();

      if (response['status'] == true) {
        await prefs.clearAll();
        prefs.removeIsLoggedIn();
        prefs.removeToken();
        prefs.removeUserData();
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Logout successfully!.',
          backgroundColor: AppColors.background,
          textColor: AppColors.white,
        );
        Get.deleteAll();
        context.go(AppRoutes.SIGNIN_SCREEN);
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        backgroundColor: AppColors.error,
        textColor: AppColors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  Future<void> deleteAccount(BuildContext context) async {
    context.loaderOverlay.show();
    try {
      final response = await profileRepo.deleteAccount();

      if (response['status'] == true) {
        prefs.removeIsLoggedIn();
        Get.deleteAll();
        await prefs.setIsLoggedIn(false);
        await prefs.clearAll();
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Account deleted successfully!.',
          backgroundColor: AppColors.chatBlueGrey,
          textColor: AppColors.white,
        );
        context.go(AppRoutes.SIGNUP_SCREEN);
      }
    } catch (e, stackTrace) {
      print('************************${stackTrace.toString()}');
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: AppColors.error,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

// ***************************** Gett Privacy Policy *****************************
  Future<void> fetchPrivacyPolicy() async {
    try {
      isLoading.value = true;
      final response = await profileRepo.getPrivacyPolicy();
      final value = PrivacyPolicyModel.fromJson(response);

      if (value.success == true && value.data != null) {
        final privacyPolicy = value.data!
            .firstWhere((element) => element.title == "privacy-policy page");

        privacyPolicyTitle.value = privacyPolicy.title ?? '';
        privacyPolicyDescription.value = privacyPolicy.description ?? '';
        privacyPolicycreatedAt.value = privacyPolicy.createdAt ?? '';

        print("********************************Privacy Policy");
        print("Title: ${privacyPolicy.title}");
        print("Description: ${privacyPolicy.description}");

        // 👉 You can now display privacyPolicy.description in your UI
      }
    } catch (e , stackTrace) {
      log(e.toString() + stackTrace.toString());
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        backgroundColor: AppColors.error,
        textColor: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchPrivacyPolicy();
  }
}
