// ignore_for_file: invalid_use_of_protected_member
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/kits/service/zego_service.dart';
import 'package:hooha/modules/call/controller/call_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/registrations/controller/subscription_screen_controller.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../models/profile_model.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/constants/enum.dart';
import '../repo/home_repo.dart';

class HomeController extends GetxController {
  final HomeRepo homeRepo = HomeRepo();
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());
  final SubscriptionScreenController subscriptionController =
      Get.put(SubscriptionScreenController());

  final AppStatusController appStatusController = Get.find();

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

    // Future.microtask(() {
    //   ZegoService().initializeSession();
    // });
    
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
            await likeUser(user.id);
            showHearts();
            print("Liked ${user.name}");
          },
          nopeAction: () async {
            await dislikeApi(user.id);
            print("Nope ${user.name}");
          },
          superlikeAction: () async {
            await handleSuperLikeSwipe(user.id);
            print("Super liked ${user.name}");
          },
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
        print(
            "fromYear: $fromYear, toYear: $toYear --- DOB : ${user?.data?.dob}");
        print(
            "user's preferences: ${user?.data?.partnerPreferences?.gender} & min age: ${user?.data?.partnerPreferences?.ageRange?.min} & max age: ${user?.data?.partnerPreferences?.ageRange?.max}");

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
  Future<void> likeUser(String userId, {BuildContext? context}) async {
    try {
      // Make API call first
      final body = {'likedUserId': userId, "superlike": isSuperLike.value};

      log("************************* Like Body $body");
      log("************************* isSuperLike ${isSuperLike.value}");
      final response = await homeRepo.likeApiCall(body);

      // Check if API call was successful
      if (response['status'] == true) {
        // Only remove user from UI if API call was successful
        profileModel.removeWhere((user) => user.id == userId);

        // Update swipe items and match engine
        swipeItems
            .removeWhere((item) => (item.content as ProfileModel).id == userId);
        matchEngine = MatchEngine(swipeItems: swipeItems);

        // Reset super like flag
        isSuperLike.value = false;
        showHearts();

        // Show success message if needed
        if (response['message'] != null &&
            appStatusController.appStatus.value?.data?.appStatus == false) {
          Fluttertoast.showToast(msg: response['message']);
        } else if (appStatusController.appStatus.value?.data?.appStatus ==
            true) {
          Fluttertoast.showToast(msg: "Friend Request Sent!");
        }
      } else if (response['status'] == false &&
          response['error'] ==
              "Superlike is only available for Plus and Platinum members") {
        // Fluttertoast.showToast(msg: response['error']);
        if (context != null) {
          AlertMessege.showAlert(
            context,
            imageIcon: AppImages.membershipIcon,
            title: "Upgrade to Plus or Platinum",
            cancelTap: () {
              Navigator.of(context).pop();
            },
            confirmTap: () {
             // Navigator.of(context).pop();
              // Add navigation to subscription screen if needed
               context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
                 "origin": "${PaymentSuccessOrigin.home}",
               });
            },
          );
        }
      } else {
        // API call failed, show error message
        Fluttertoast.showToast(
          msg: response['message'] ?? "Failed to like user. Please try again.",
          toastLength: Toast.LENGTH_LONG,
        );
      }
    } catch (e) {
      print("Error liking user: $e");
      Fluttertoast.showToast(
        msg: "Network error. Please check your connection and try again.",
        toastLength: Toast.LENGTH_LONG,
      );
    }
  }

// Dislike user
  Future<void> dislikeApi(String userId) async {
    try {
      // Make API call first
      final body = {'dislikedUserId': userId};
      final response = await homeRepo.dislikeApiCall(body);

      // Check if API call was successful
      if (response['status'] == true) {
        // Only remove user from UI if API call was successful
        profileModel.removeWhere((user) => user.id == userId);

        // Update swipe items and match engine
        swipeItems
            .removeWhere((item) => (item.content as ProfileModel).id == userId);
        matchEngine = MatchEngine(swipeItems: swipeItems);

        // Show success message if needed
        if (response['message'] != null) {
          Fluttertoast.showToast(msg: response['message']);
        }
      } else {
        // API call failed, show error message
        Fluttertoast.showToast(
          msg: response['message'] ??
              "Failed to dislike user. Please try again.",
          toastLength: Toast.LENGTH_LONG,
        );
      }
    } catch (e) {
      print("Error disliking user: $e");
      Fluttertoast.showToast(
        msg: "Network error. Please check your connection and try again.",
        toastLength: Toast.LENGTH_LONG,
      );
    }
  }

  // Show hearts
  void showHearts() {
    showingHearts.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      showingHearts.value = false;
    });
  }

  // Handle manual swipe with animation
  Future<void> handleManualSwipe(String userId, bool isLike,
      {BuildContext? context}) async {
    try {
      bool apiSuccess = false;

      if (isLike) {
        // Store original state for rollback if needed
        final originalProfileModel = List<ProfileModel>.from(profileModel);
        final originalSwipeItems = List<SwipeItem>.from(swipeItems);

        await likeUser(userId, context: context);

        // Check if the user was actually removed (API success)
        apiSuccess = !profileModel.any((user) => user.id == userId);

        if (!apiSuccess) {
          // API failed, restore original state
          profileModel.value = originalProfileModel;
          swipeItems.clear();
          swipeItems.addAll(originalSwipeItems);
          matchEngine = MatchEngine(swipeItems: swipeItems);
        }
      } else {
        // Store original state for rollback if needed
        final originalProfileModel = List<ProfileModel>.from(profileModel);
        final originalSwipeItems = List<SwipeItem>.from(swipeItems);

        await dislikeApi(userId);

        // Check if the user was actually removed (API success)
        apiSuccess = !profileModel.any((user) => user.id == userId);

        if (!apiSuccess) {
          // API failed, restore original state
          profileModel.value = originalProfileModel;
          swipeItems.clear();
          swipeItems.addAll(originalSwipeItems);
          matchEngine = MatchEngine(swipeItems: swipeItems);
        }
      }

      // Only trigger visual swipe animation if API was successful
      if (apiSuccess) {
        if (isLike) {
          matchEngine.currentItem?.like();
        } else {
          matchEngine.currentItem?.nope();
        }

        Future.delayed(const Duration(milliseconds: 200), () {
          if (matchEngine.currentItem != null) {
            
            matchEngine.cycleMatch();
          }
          update(); 
        });
      }
    } catch (e) {
      log("************************* Error handling manual swipe: $e");
      Fluttertoast.showToast(
        msg: "Something went wrong. Please try again.",
        toastLength: Toast.LENGTH_LONG,
      );
    }
  }

  // Handle super like swipe with validation
  Future<void> handleSuperLikeSwipe(String userId,
      {BuildContext? context}) async {
    try {
      if (await hasSuperLikeSubscription()) {
        final originalProfileModel = List<ProfileModel>.from(profileModel);
        final originalSwipeItems = List<SwipeItem>.from(swipeItems);

        isSuperLike.value = true;
        await likeUser(userId, context: context);

        final apiSuccess = !profileModel.any((user) => user.id == userId);

        if (apiSuccess) {
          print("************************* Super Like Success");
          showHearts();
        } else {
          print("************************* Super Like Failed");
          profileModel.value = originalProfileModel;
          swipeItems.clear();
          swipeItems.addAll(originalSwipeItems);
          matchEngine = MatchEngine(swipeItems: swipeItems);
          isSuperLike.value = false; // Reset super like flag
        }
      } else {
        Fluttertoast.showToast(
          msg:
              "Super like is only available for premium users. Upgrade to premium to use super like!",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e) {
      print("Error handling super like swipe: $e");
      Fluttertoast.showToast(
        msg: "Something went wrong. Please try again.",
        toastLength: Toast.LENGTH_LONG,
      );
    }
  }

  // Check if user has super like subscription
  Future<bool> hasSuperLikeSubscription() async {
    try {
      // Check if user has an active subscription with super like feature
      final hasSuperLikePlan =
          subscriptionController.subscriptionplan.value?.data?.any(
                  (plan) => plan.isActive == true && plan.superLike == true) ??
              false;

      return hasSuperLikePlan;
    } catch (e) {
      print("Error checking super like subscription: $e");
      return false;
    }
  }

  // Clear all profiles and reset state
  void clearAllProfiles() {
    profileModel.clear();
    swipeItems.clear();
    isStackFinished.value = false;
    currentIndex.value = 0;
  }
}
