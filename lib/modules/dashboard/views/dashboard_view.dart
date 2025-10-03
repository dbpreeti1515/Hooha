import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/dashboard/widgets/dasboard_app_bar.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import '../../../forDeployment/app_controller/app_status_controller.dart';
import '../controllers/bottomNavigationBarController.dart';

class DashboardView extends StatelessWidget {
  final int? preferredIndex;
  DashboardView({
    super.key,
    this.preferredIndex,
  });

  final AppStatusController appStatusController = Get.find<AppStatusController>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller =
        Get.put(NavigationMenuController(preferredIndex: preferredIndex));
    Get.put(HomeController());

    var appStatus = appStatusController.appStatus.value?.data?.appStatus;

    // Ensure the correct page is displayed after controller initialization
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.ensureCorrectPage();
    });

    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        appBar: DashboardAppBar(height: height, width: width),
        body: PageView.builder(
          physics: const NeverScrollableScrollPhysics(),
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          itemCount: controller.pages.length,
          itemBuilder: (context, index) {
            return controller.pages[index];
          },
        ),
        bottomNavigationBar: appStatus == true ? BottomAppBar(
          padding: EdgeInsets.only(top: 6),
          height: height * 0.09,
          color: Color(0xFF0D052E),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              BottomNavBarItem(index: 0), // Home
              BottomNavBarItem(index: 1), // Like
              // BottomNavBarItem(index: 2), // Horoscope
              BottomNavBarItem(index: 3), // Chats
              BottomNavBarItem(index: 4), // Profile
            ],
          ),
        ) : BottomAppBar(
          padding: EdgeInsets.only(top: 6),
          height: height * 0.09,
          color: Color(0xFF0D052E),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              BottomNavBarItem(index: 0), // Home
              BottomNavBarItem(index: 1), // Like
              BottomNavBarItem(index: 2), // Horoscope
              BottomNavBarItem(index: 3), // Chats
              BottomNavBarItem(index: 4), // Profile
            ],
          ),
        ),
      ),
    );
  }
}

class BottomNavBarItem extends StatelessWidget {
  final int index;

  const BottomNavBarItem({
    required this.index,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = NavigationMenuController.instance;
    return Obx(
      () {
        final isSelected = controller.selectedIndex.value == index;
        return Row(
          children: [
            GestureDetector(
              onTap: () => controller.onItemTapped(index),
              child: SvgPicture.asset(
                isSelected
                    ? controller.bottomBarItems[index].selectedIcon
                    : controller.bottomBarItems[index].unselectedIcon,
              ),
            ),
          ],
        );
      },
    );
  }
}
