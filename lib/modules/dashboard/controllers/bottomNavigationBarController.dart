import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/view/chat_screen.dart';
import 'package:hooha/modules/horoscope/view/horoscope_screen.dart';
import 'package:hooha/modules/liked_by/view/liked_by_screen.dart';
import 'package:hooha/modules/profile/view/screens/profile_screen.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';

import '../../home/view/home_screen.dart';

class NavigationMenuController extends GetxController {
  static NavigationMenuController get instance => Get.find();

  final int? preferredIndex;
  NavigationMenuController({this.preferredIndex});

  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;

  List<BottomBarItemModel> bottomBarItems = [
    BottomBarItemModel(
      title: "Home",
      selectedIcon: AppImages.homeSelectedIcon,
      unselectedIcon: AppImages.homeUnselectedIcon,
    ),
    BottomBarItemModel(
      title: "Liked By",
      selectedIcon: AppImages.likeSelectedIcon,
      unselectedIcon: AppImages.likeUnselectedIcon,
    ),
    BottomBarItemModel(
      title: "Horoscope",
      selectedIcon: AppImages.horoscopeSelectedIcon,
      unselectedIcon: AppImages.horoscopeUnselectedIcon,
    ),
    BottomBarItemModel(
      title: "Chats",
      selectedIcon: AppImages.chatSelectedIcon,
      unselectedIcon: AppImages.chatUnselectedIcon,
    ),
    BottomBarItemModel(
      title: "Profile",
      selectedIcon: AppImages.profileSelectedIcon,
      unselectedIcon: AppImages.profileUnselectedIcon,
    ),
  ];

  @override
  void onInit() async {
    selectedIndex.value = preferredIndex ?? 0;
    pageController = PageController(initialPage: selectedIndex.value);
    super.onInit();
  }

  List<Widget> pages = [
    HomeScreen(),
    LikedByScreen(),
    HoroscopeScreen(),
    ChatScreen(),
    ProfileScreen(),
    // AppRoutes.getScreenByRoute(AppRoutes.HOME_SCREEN),
    // AppRoutes.getScreenByRoute(AppRoutes.LIKED_BY_SCREEN),
    // AppRoutes.getScreenByRoute(AppRoutes.HOROSCOPE_SCREEN),
    // AppRoutes.getScreenByRoute(AppRoutes.CHAT_DETAIL_SCREEN),
    // AppRoutes.getScreenByRoute(AppRoutes.PROFILE_SCREEN),
  ];

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
    pageController.jumpToPage(index);
  }

  // void onItemTapped(int index) {
  //   selectedIndex.value = index;
  //
  //   final path = [
  //     AppRoutes.HOME_SCREEN,
  //     AppRoutes.LIKED_BY_SCREEN,
  //     AppRoutes.HOROSCOPE_SCREEN,
  //     AppRoutes.CHAT_SCREEN,
  //     AppRoutes.PROFILE_SCREEN,
  //   ][index];
  //
  //   GoRouter.of(AppRes.appContext).go(path);
  // }

  void onPageChanged(int index) {
    selectedIndex.value = index;
  }
}

class BottomBarItemModel {
  final String title;
  final String selectedIcon;
  final String unselectedIcon;

  BottomBarItemModel({
    required this.title,
    required this.selectedIcon,
    required this.unselectedIcon,
  });
}



