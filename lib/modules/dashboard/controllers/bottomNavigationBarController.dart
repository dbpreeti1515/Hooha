import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/chat/view/chat_screen.dart';
import 'package:hooha/modules/horoscope/view/horoscope_screen.dart';
import 'package:hooha/modules/liked_by/view/liked_by_screen.dart';
import 'package:hooha/modules/profile/view/screens/profile_screen.dart';
import 'package:hooha/utils/constants/app_images.dart';

import '../../../forDeployment/app_controller/app_status_controller.dart';
import '../../home/view/home_screen.dart';

class NavigationMenuController extends GetxController {
  static NavigationMenuController get instance => Get.find();

  final AppStatusController appStatusController = Get.find();

  final int? preferredIndex;
  NavigationMenuController({this.preferredIndex});

  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;
  late List<BottomBarItemModel> bottomBarItems;

  @override
  void onInit() async {
    selectedIndex.value = preferredIndex ?? 0;
    pageController = PageController(initialPage: selectedIndex.value);
    
    // Initialize bottomBarItems here where appStatusController is available
    bottomBarItems = [
      BottomBarItemModel(
        title: "Home",
        selectedIcon: AppImages.homeSelectedIcon,
        unselectedIcon: AppImages.homeUnselectedIcon,
      ),
      BottomBarItemModel(
        title: "Liked By",
        selectedIcon: appStatusController.appStatus.value?.data?.appStatus == true ? AppImages.friendSelectedIcon : AppImages.likeSelectedIcon,
        unselectedIcon: appStatusController.appStatus.value?.data?.appStatus == true ? AppImages.friendUnselectedIcon : AppImages.likeUnselectedIcon,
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
    
    super.onInit();
  }

  List<Widget> pages = [
    HomeScreen(),
    LikedByScreen(),
    HoroscopeScreen(),
    ChatScreen(),
    ProfileScreen(), 
  ];

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
    if (pageController.hasClients) {
      pageController.jumpToPage(index);
    }
  }

  void onPageChanged(int index) {
    selectedIndex.value = index;
  }

  // Method to ensure proper page synchronization
  void ensureCorrectPage() {
    if (pageController.hasClients) {
      pageController.jumpToPage(selectedIndex.value);
    }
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
