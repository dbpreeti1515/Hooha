import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../model/dummy_user.dart';

class HomeController extends GetxController {
  /// PageController for the Profile Images
  final PageController imageController = PageController();
  late MatchEngine matchEngine;

  Rx<int> currentIndex = 0.obs;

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

  final users = <DummyUser>[
    DummyUser(
      name: 'Dawn Howell',
      age: 23,
      image: AppImages.dummyUserOne,
      zodiacIcon: AppImages.ariesIcon),
    DummyUser(
        name: 'Emma Watson',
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

  @override
  void onInit() {
    super.onInit();

    swipeItems.addAll(
      users.map((user) => SwipeItem(
            content: user,
            likeAction: () => print("Liked ${user.name}"),
            nopeAction: () => print("Nope ${user.name}"),
          )),
    );

    matchEngine = MatchEngine(swipeItems: swipeItems);
  }
}
