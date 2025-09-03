import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/liked_by/model/liked_by_model.dart';
import 'package:hooha/modules/liked_by/repository/liked_by_repository.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:hooha/modules/home/repo/home_repo.dart';
import '../../home/controller/home_controller.dart';

class LikedByController extends GetxController {
  final LikedByRepository _repository = LikedByRepository();
  final homeRepo = HomeRepo();
  final HomeController homeController = Get.put(HomeController());

  // Reactive user object
  var likedByUsers = Rxn<LikedByModel>();

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getLikedByUsers();
  }

  // Fetching profile who liked current user
  Future<void> getLikedByUsers() async {
    try {
      isLoading.value = true;
      final response = await _repository.getLikedByUser();

      if (response['data'] != null) {
        likedByUsers.value = LikedByModel.fromJson(response);
        Fluttertoast.showToast(
            msg: response['message'] ?? "Liked Profile Fetched Successfully",
            toastLength: Toast.LENGTH_SHORT,
            backgroundColor: AppColors.chatBackground,
            textColor: AppColors.white);
      } else {
        throw Exception('Failed to load user data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Future<void> likeUser(BuildContext context, String userId) async {
  //   try {
  //     context.loaderOverlay.show();

  //     // 🔹 Remove immediately from local profile list (optimistic update)
  //     homeController.profileModel.removeWhere((user) => user.id == userId);
  //     homeController.profileModel.refresh();

  //     final body = {'likedUserId': userId};
  //     await homeRepo.likeApiCall(body);

  //     // 🔹 Refresh data after API success
  //     await homeController.fetchMatchedProfiles();

  //     homeController.showHearts();

  //     // 🔹 Navigate back to HomeScreen
  //     if (context.mounted) context.pop();
  //   } catch (e) {
  //     print("Error liking user: $e");
  //   } finally {
  //     context.loaderOverlay.hide();
  //   }
  // }

  // Future<void> dislikeApi(BuildContext context, String userId) async {
  //   try {
  //     context.loaderOverlay.show();

  //     // 🔹 Remove immediately from local profile list (optimistic update)
  //     homeController.profileModel.removeWhere((user) => user.id == userId);
  //     homeController.profileModel.refresh();

  //     final body = {'dislikedUserId': userId};
  //     await homeRepo.dislikeApiCall(body);

  //     // 🔹 Refresh data after API success
  //     await homeController.fetchMatchedProfiles();

  //     // 🔹 Navigate back to HomeScreen
  //     if (context.mounted) context.pop();
  //   } catch (e) {
  //     print("Error disliking user: $e");
  //   } finally {
  //     context.loaderOverlay.hide();
  //   }
  // }

  Future<void> likeUser(BuildContext context, String userId) async {
    try {
      context.loaderOverlay.show();

      // 🔹 Optimistic update: remove locally
      likedByUsers.value?.data!.removeWhere((user) => user.id == userId);
      likedByUsers.refresh();

      final body = {'likedUserId': userId};
      await homeRepo.likeApiCall(body);

      // 🔹 Refresh list after API success
      await getLikedByUsers();
      await homeController.fetchMatchedProfiles();

      homeController.showHearts();

      if (context.mounted) context.pop();
    } catch (e) {
      print("Error liking user: $e");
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
      await homeController.fetchMatchedProfiles();

      if (context.mounted) context.pop();
    } catch (e) {
      print("Error disliking user: $e");
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
