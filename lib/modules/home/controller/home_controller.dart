import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../../../models/profile_model.dart';
import '../model/dummy_user.dart';
import '../repo/home_repo.dart';

class HomeController extends GetxController {
  /// PageController for the Profile Images
  final PageController imageController = PageController();
  late MatchEngine matchEngine;

  final CurrentUserController currentUserController = Get.find();

  Rx<int> currentIndex = 0.obs;
  RxList<ProfileModel> profileModel = <ProfileModel>[].obs;
  RxBool isLoading = true.obs; // Observable loading state

  /// Update the current page index
  void updatePage(int index) {
    currentIndex.value = index;
  }

  /// Navigate to the next page
  void nextPage() {
    currentIndex.value++;
    imageController.nextPage(
        duration: const Duration(milliseconds: 500), curve: Curves.ease);
  }

  /// Navigate to the previous page
  void previousPage() {
    currentIndex.value--;
    imageController.previousPage(
        duration: const Duration(milliseconds: 500), curve: Curves.ease);
  }

  // Repository instance
  HomeRepo homeRepo = HomeRepo();

// Fetch matched profiles from the API
  Future<void> fetchMatchedProfiles() async {
    try {
      isLoading.value = true;
      var user = currentUserController.userModel.value;

      // User's own birth year
      int currentYear = DateTime.now().year;

      // Convert partner's age preference (18–30) to years
      int? minAge = user?.data?.partnerPreferences?.ageRange?.min;
      int? maxAge = user?.data?.partnerPreferences?.ageRange?.max;

      int? fromYear = maxAge != null ? currentYear - maxAge : null;
      int? toYear = minAge != null ? currentYear - minAge : null;

      print( "fromYear: $fromYear, toYear: $toYear --- DOB : ${user?.data?.dob}");

      final queryParameters = {
        'gender': user?.data?.partnerPreferences?.gender,
        'fromYear': fromYear?.toString(),
        'toYear': toYear?.toString(),
      };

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
  // final users= MatchedUser.fromJson(userJson).obs;

  // Fetch matched profiles from the API
  Future<void> fetchUserById(String id) async {
    try {
      isLoading.value = true;
      var user = currentUserController.userModel.value;

      // User's own birth year
      int currentYear = DateTime.now().year;

      // Convert partner's age preference (18–30) to years
      int? minAge = user?.data?.partnerPreferences?.ageRange?.min;
      int? maxAge = user?.data?.partnerPreferences?.ageRange?.max;

      int? fromYear = maxAge != null ? currentYear - maxAge : null;
      int? toYear = minAge != null ? currentYear - minAge : null;

      print( "fromYear: $fromYear, toYear: $toYear --- DOB : ${user?.data?.dob}");

      final body = {
        'targetUserId': id
      };

      final response =  await homeRepo.getUserById(body);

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

  late final swipeItems = <SwipeItem>[];

  void initializeSwipeItems() {
    swipeItems.clear();
    for (var user in profileModel) {
      //for (var user in preferenceFilteredUsers)
      // print('-=-=-=-=-=FILTERED USERS VALUE-=--=-==-= ${filteredUsers.isEmpty}');
      swipeItems.add(
        SwipeItem(
          content: user,
          likeAction: () async {
            // await likeUser(user.uid ?? '');
            // undoUserList.add(user.uid ?? '');
            // showHearts();
            print("Liked ${user.name}");
          },
          nopeAction: () async {
            // await dislikeUser(user.uid ?? '');
            // undoUserList.add(user.uid ?? '');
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

  @override
  void onInit() {
    super.onInit();
    // initializeSwipeItems();
    fetchMatchedProfiles();
  }
}
