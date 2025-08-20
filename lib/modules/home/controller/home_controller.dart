import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../model/dummy_user.dart';
import '../repo/home_repo.dart';

class HomeController extends GetxController {
  /// PageController for the Profile Images
  final PageController imageController = PageController();
  late MatchEngine matchEngine;

  Rx<int> currentIndex = 0.obs;
  RxList<MatchedUser> matchedUsers = <MatchedUser>[].obs;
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
      // Set isLoading to true when starting to fetch data
      isLoading.value = true;

      // Call the matchedProfile function from HomeRepo to get the matched profiles
      final response = await homeRepo.matchedProfiles();

      // Assuming the response contains a "data" field with the matched users
      if (response['status'] == true) {
        // Parse the matched users
        List<dynamic> data = response['data'];
        if (data.isEmpty) {
          print("No matched profiles found.");
          return; // Exit if no matched profiles are found
        }
        if (data != null) {
          print("Matched profiles fetched successfully. Data: $data");
          // Convert the raw data into MatchedUser objects
          matchedUsers.value = data
              .map((userJson) => MatchedUser.fromJson(userJson))
              .toList();

          // Populate the swipeItems list with MatchedUser data
          // swipeItems.clear(); // Clear any old swipe items if necessary
          // swipeItems.addAll(
          //   matchedUsers.map((user) => SwipeItem(
          //     content: user,
          //     likeAction: () => print("Liked ${user.name}"),
          //     nopeAction: () => print("Nope ${user.name}"),
          //   )),
          // );
          //
          // // Initialize the matchEngine after swipeItems is populated
          // matchEngine = MatchEngine(swipeItems: swipeItems);
          // update(); // Trigger UI update
          initializeSwipeItems();
        } else {
          print("No matched profiles found in the response.");
          return; // Exit if no matched profiles are found
        }


      } else {
        print("No matched profiles found.");
        // You can handle the case where no matched profiles were found
      }
    } catch (e) {
      print("Error fetching matched profiles: $e");
      // Handle the error (show a message or retry)
    } finally {
      // Set isLoading to false when the data is fetched
      isLoading.value = false;
    }
  }
  // final users= MatchedUser.fromJson(userJson).obs;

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
    for (var user in matchedUsers) {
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
