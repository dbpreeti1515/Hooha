import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:swipe_cards/swipe_cards.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../../kits/constants/zego_constant.dart';
import '../../../models/profile_model.dart';
import '../model/dummy_user.dart';
import '../repo/home_repo.dart';

class HomeController extends GetxController {
  final HomeRepo homeRepo = HomeRepo();
  final CurrentUserController currentUserController = Get.find();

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

  final RxBool isStackFinished = false.obs;
  RxBool isLoading = true.obs;
   RxBool isOneTimeLoaderShow = true.obs;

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
    isOneTimeLoaderShow.value = false;
    // Initialize Zego Call Invitation Service    
    _initZegoCallInvitationService();
  }

  ///  Initialize Zego Call Invitation Service
  void _initZegoCallInvitationService() {
    var currentUser = currentUserController.userModel.value?.data;

    ZegoUIKitPrebuiltCallInvitationService().init(
      appID: ZegoConfig.appId,
      appSign: ZegoConfig.appSign,
      userID: currentUser?.userId ?? '',
      userName: currentUser?.name ?? '',
      plugins: [ZegoUIKitSignalingPlugin()],
      requireConfig: (ZegoCallInvitationData data) {
        final isVideo = data.type == ZegoCallInvitationType.videoCall;
        final isGroup = data.invitees.length > 1;

        if (isGroup) {
          return isVideo
              ? ZegoUIKitPrebuiltCallConfig.groupVideoCall()
              : ZegoUIKitPrebuiltCallConfig.groupVoiceCall();
        } else {
          return isVideo
              ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
              : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall();
        }
      },
    );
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
            await likeUser(user.id ?? '');
            showHearts();
            print("Liked ${user.name}");
          },
          nopeAction: () async {
            await dislikeApi(user.id ?? '');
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

  // Fetch matched profiles from the API
  Future<void> fetchMatchedProfiles() async {
    try {
      isLoading.value = true;
      Map<String, dynamic> queryParameters = {};

      if (isApplyFilter.value) {
        // Assign default or filtered values to queryParameters here if needed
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

        print(
            "fromYear: $fromYear, toYear: $toYear --- DOB : ${user?.data?.dob}");

        queryParameters = {
          'gender': user?.data?.partnerPreferences?.gender,
          'fromYear': fromYear?.toString(),
          'toYear': toYear?.toString(),
        };
      }

      final response =
          await homeRepo.matchedProfiles(queryParams: queryParameters);

      if (response['status'] == true) {
        List<dynamic> data = response['data'] ?? [];
        if (data.isEmpty) {
          print("No matched profiles found.");
          return;
        }

        profileModel.value =
            data.map((userJson) => ProfileModel.fromJson(userJson)).toList();

        initializeSwipeItems();
      } else {
        print("No matched profiles found.");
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
      final body = {'likedUserId': userId};
      await homeRepo.likeApiCall(body);

      // await fetchMatchedProfiles();
    } catch (e) {
      print("Error liking user: $e");
    }
  }

  // Dislike user
  Future<void> dislikeApi(String userId) async {
    try {
      final body = {'dislikedUserId': userId};
      await homeRepo.dislikeApiCall(body);

      // await fetchMatchedProfiles();
    } catch (e) {
      print("Error liking user: $e");
    }
  }

  // Show hearts
  void showHearts() {
    showingHearts.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      showingHearts.value = false;
    });
  }

  final users = <DummyUser>[
    DummyUser(
        name: 'Dawn Ho',
        age: 23,
        image: AppImages.dummyUserOne,
        zodiacIcon: AppImages.ariesIcon),
    DummyUser(
        name: 'Emma Won',
        age: 25,
        image: AppImages.dummyUserThree,
        zodiacIcon: AppImages.cancerIcon),
    DummyUser(
        name: 'Shane Paul',
        age: 25,
        image: AppImages.dummyUserTwo,
        zodiacIcon: AppImages.leoIcon),
  ];
}
