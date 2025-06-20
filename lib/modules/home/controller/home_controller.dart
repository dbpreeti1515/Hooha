import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../model/dummy_user.dart';

class HomeController extends GetxController {
  late MatchEngine matchEngine;

  final users = <DummyUser>[
    DummyUser(
      name: 'Dawn Howell',
      age: 23,
      image: AppImages.dummyUserOne,
      zodiacIcon: AppImages.ariesIcon),
    DummyUser(
        name: 'Emma Watson',
        age: 25,
        image: AppImages.dummyUserTwo,
        zodiacIcon: AppImages.cancerIcon),
    DummyUser(
        name: 'Shane Paul',
        age: 25,
        image: AppImages.dummyUserThree,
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
