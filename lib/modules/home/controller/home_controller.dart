// ignore_for_file: invalid_use_of_protected_member
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/kits/service/zego_service.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:swipe_cards/swipe_cards.dart'; 
import '../../../models/profile_model.dart';
import '../repo/home_repo.dart';

class HomeController extends GetxController {
  final HomeRepo homeRepo = HomeRepo();
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  // PageController for the Profile Images
  final PageController imageController = PageController();
  Rx<int> currentIndex = 0.obs;

  // Booleans
  var isUserFetched = false.obs;
  var isFilterApplied = false.obs;
  final RxBool showingHearts = false.obs;
  final RxList<String>? filterGenderList = <String>[].obs;
  final RxInt? filterMaxFrom = RxInt(0);
  final RxInt? filterMinTo = RxInt(0);
  final RxBool isApplyFilter = false.obs;
  // for superLike
  final RxBool isSuperLike = false.obs;

  final RxBool isStackFinished = false.obs;
  RxBool isLoading = true.obs;

  // Swipe and users
  final List<SwipeItem> swipeItems = [];
  RxList<ProfileModel> profileModel = <ProfileModel>[].obs;
  // match engine for swiping
  late MatchEngine matchEngine;

  // onInit()
  @override
  void onInit() {
    super.onInit();
    fetchMatchedProfiles();
    Get.put(CallController());
    // callController.initZegoCallInvitationService();
 
    isLoading.value = false;

    Future.microtask(() {
      ZegoService().initializeSession();
    }); 
  }

  // -- FOR Image swiping logic
  // Update the current page index
  void updatePage(int index) {
    currentIndex.value = index;
  }

  // Navigate to the next page
  void nextPage() {
    currentIndex.value++;
    imageController.nextPage(
        duration: const Duration(milliseconds: 500), curve: Curves.ease);
  }

  // Navigate to the previous page
  void previousPage() {
    currentIndex.value--;
    imageController.previousPage(
        duration: const Duration(milliseconds: 500), curve: Curves.ease);
  }
  // --

  // Initialize swipe items
  void initializeSwipeItems() {
    swipeItems.clear();
    for (var user in profileModel) {
      swipeItems.add(
        SwipeItem(
          content: user,
          likeAction: () async {
            await likeUser(user.id );
            showHearts();
            print("Liked ${user.name}");
          },
          nopeAction: () async {
            await dislikeApi(user.id);
            print("Nope ${user.name}");
          },
          // onSlideUpdate: (region) {
          //   // Optionally show overlay text
          // },
        ),
      );
    }
    matchEngine = MatchEngine(swipeItems: swipeItems);
  }

  // Fetch matched profiles from the API.
  Future<void> fetchMatchedProfiles() async {
    try {
      isLoading.value = true;
      Map<String, dynamic> queryParameters = {};

      if (isApplyFilter.value) {
        int currentYear = DateTime.now().year;

        int? fromYear = filterMaxFrom?.value != null
            ? currentYear - filterMaxFrom!.value
            : null;

        int? toYear = filterMinTo?.value != null
            ? currentYear - filterMinTo!.value
            : null;
        queryParameters = {
          'gender': filterGenderList?.value,
          'fromYear': fromYear?.toString(),
          'toYear': toYear?.toString(),
        };
      } else {
        isApplyFilter.value = false;
        int? fromYear;
        int? toYear;

        var user = currentUserController.userModel.value;

        // User's own birth year
        int currentYear = DateTime.now().year;

        // Convert partner's age preference (18–30) to years
        int? minAge = user?.data?.partnerPreferences?.ageRange?.min;
        int? maxAge = user?.data?.partnerPreferences?.ageRange?.max;

        fromYear = maxAge != null ? currentYear - maxAge : null;
        toYear = minAge != null ? currentYear - minAge : null;

        print("=== FETCHING MATCHED PROFILES ===");
        print("User model: ${user?.data?.userId}");
        print("fromYear: $fromYear, toYear: $toYear --- DOB : ${user?.data?.dob}");
        print("user's preferences: ${user?.data?.partnerPreferences?.gender} & min age: ${user?.data?.partnerPreferences?.ageRange?.min} & max age: ${user?.data?.partnerPreferences?.ageRange?.max}");

        // queryParameters = {
        //   'gender': user?.data?.partnerPreferences?.gender,
        //   'fromYear': fromYear?.toString(),
        //   'toYear': toYear?.toString(),
        // };
        
        print("Query parameters being sent: $queryParameters");
      }
      log("************************** Query Parameters $queryParameters");

      final response =
          await homeRepo.matchedProfiles(queryParams: queryParameters);

      print("=== API RESPONSE ===");
      print("Response status: ${response['status']}");
      print("Response data: ${response['data']}");
      print("Response message: ${response['message']}");

      if (response['status'] == true) {
        List<dynamic> data = response['data'] ?? [];
        print("Data length: ${data.length}");
        
        if (data.isEmpty) {
          print("No matched profiles found - data is empty");
          // Clear existing profiles when no matches found
          clearAllProfiles();
          return;
        }

        profileModel.value =
            data.map((userJson) => ProfileModel.fromJson(userJson)).toList();

        print("---=-------Matched profiles: ${profileModel.first.name}");
        print("Total profiles loaded: ${profileModel.length}");

        initializeSwipeItems();
      } else {
        print("API returned false status: ${response['message']}");
        // Clear existing profiles when API returns false
        profileModel.clear();
        swipeItems.clear();
      }
    } catch (e) {
      print("Error fetching matched profiles: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch matched profiles from the API
  Future<void> fetchUserById(String id) async {
    try {
      isLoading.value = true;

      final body = {'targetUserId': id};

      final response = await homeRepo.getUserById(body);

      if (response['status'] == true) {
        List<dynamic> data = response['data'] ?? [];
        if (data.isEmpty) {
          print("No matched profiles found.");
          return;
        }

        profileModel.value =
            data.map((userJson) => ProfileModel.fromJson(userJson)).toList();
      } else {
        print("No matched profiles found.");
      }
    } catch (e) {
      print("Error fetching matched profiles: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Like user
Future<void> likeUser(String userId) async {
  try {
    profileModel.removeWhere((user) => user.id == userId);
    initializeSwipeItems(); 

    final body = {'likedUserId': userId, "superlike": isSuperLike.value};
    await homeRepo.likeApiCall(body);

    showHearts();
  } catch (e) {
    print("Error liking user: $e");
  }
}

// Dislike user
Future<void> dislikeApi(String userId) async {
  try {
    // 🔹 Optimistic removal
    profileModel.removeWhere((user) => user.id == userId);
    initializeSwipeItems(); 
    final body = {'dislikedUserId': userId};
    await homeRepo.dislikeApiCall(body);
  } catch (e) {
    print("Error disliking user: $e");
  }
}

  // Show hearts
  void showHearts() {
    showingHearts.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      showingHearts.value = false;
    });
  }

  // Clear all profiles and reset state
  void clearAllProfiles() {
    profileModel.clear();
    swipeItems.clear();
    isStackFinished.value = false;
    currentIndex.value = 0;
  }
}
