import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/liked_by/model/find_friends_model.dart';
import 'package:hooha/modules/liked_by/model/liked_by_model.dart';
import 'package:hooha/modules/liked_by/repository/liked_by_repository.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
import 'package:hooha/utils/constants/enum.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:hooha/modules/home/repo/home_repo.dart';
import '../../dashboard/controllers/bottomNavigationBarController.dart';
import '../../home/controller/home_controller.dart';

class LikedByController extends GetxController {
  final LikedByRepository _repository = LikedByRepository();
  final homeRepo = HomeRepo();
  final HomeController homeController = Get.put(HomeController());

  final AppStatusController appStatusController = Get.find();

  // List of Tab Items
  List<String> tabs = ['Astrological Matches', 'Friend Finder'];

  // Reactive user object
  var likedByUsers = Rxn<LikedByModel>();
  var friendFinder = Rxn<FindFriendsModel>();

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getLikedByUsers();
    // getFindsFriends();
  }

  // Fetching profile who liked current user
  Future<void> getLikedByUsers() async {
    try {
      isLoading.value = true;
      final response = await _repository.getLikedByUser();

      if (response['data'] != null) {
        likedByUsers.value = LikedByModel.fromJson(response);
        // Fluttertoast.showToast(
        //     msg: response['message'] ?? "Liked Profile Fetched Successfully",
        //     toastLength: Toast.LENGTH_SHORT,
        //     backgroundColor: AppColors.chatBackground,
        //     textColor: AppColors.white);
      } else {
        throw Exception('Failed to load user data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> likeUser(BuildContext context, String userId) async {
    try {
      context.loaderOverlay.show();

      // 🔹 Optimistic update: remove locally
      likedByUsers.value?.data!.removeWhere((user) => user.id == userId);
      likedByUsers.refresh();

      final body = {
        'likedUserId': userId,
        'superLike': homeController.isSuperLike.value
      };

      var appStatus = appStatusController.appStatus.value?.data?.appStatus;

      log('************************Body $body');
      final response = await homeRepo.likeApiCall(body);
      await getLikedByUsers();
      await getFindsFriends();
      await homeController.fetchMatchedProfiles();

      if (response['status'] == true) {
        homeController.showHearts();
        if (response['match'] == true) {
          if (context.mounted) {
            AppSnackBar.showSnackbar(
                context: context,
                title: appStatus == true ? "Good luck!" : "It's a match!",
                message: appStatus == true
                    ? "Friend Request Accepted!"
                    : "You have liked this user.",
                type: SnackbarType.success);
            // 👇 Delay before popping
            Future.delayed(const Duration(seconds: 1), () async {
              if (context.mounted) {
                await getLikedByUsers();
                Get.delete<NavigationMenuController>();
                context.go('${AppRoutes.DASHBOARD_VIEW}?preferredIndex=3'); 
              }
            });
          }
        } else {
          if (context.mounted) {
            AppSnackBar.showSnackbar(
                context: context,
                title: "Profile Liked",
                message: "Friend request sent successfully",
                type: SnackbarType.success);
          }
          await getLikedByUsers();
        }
      }

      // if (appStatus == true) {
      //   if (response['status'] == true) {
      //     Fluttertoast.showToast(msg: "Friend Request Accepted!");
      //   }  
      // }
    } catch (e) {
      print("Error liking user: $e");
      Fluttertoast.showToast(msg: "Something went wrong. Please try again.");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  Future<void> dislikeApi(BuildContext context, String userId) async {
    try {
      context.loaderOverlay.show();

      // 🔹 Optimistic update: remove locally
      likedByUsers.value?.data!.removeWhere((user) => user.id == userId);
      likedByUsers.refresh();

      final body = {'dislikedUserId': userId};
      await homeRepo.dislikeApiCall(body);

      // 🔹 Refresh list after API success
      await getLikedByUsers();
      await getFindsFriends();
      await homeController.fetchMatchedProfiles();

      if (context.mounted) context.pop();
    } catch (e) {
      print("Error disliking user: $e");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // for finding a frind
  Future<void> getFindsFriends() async {
    try {
      isLoading.value = true;
      final response = await _repository.getFriendFinder();

      if (response['data'] != null) {
        friendFinder.value = FindFriendsModel.fromJson(response);
        // Fluttertoast.showToast(
        //     msg: response['message'] ?? "Liked Profile Fetched Successfully",
        //     toastLength: Toast.LENGTH_SHORT,
        //     backgroundColor: AppColors.chatBackground,
        //     textColor: AppColors.white);
      } else {
        throw Exception('Failed to load user data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
