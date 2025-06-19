import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/dashboard/widgets/dasboard_app_bar.dart';
import '../../../utils/constants/app_images.dart';
import '../controllers/bottomNavigationBarController.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(NavigationMenuController());

    return SafeArea(
      child: Scaffold(
        appBar: DashboardAppBar(height: height, width: width ),

        // AppBar(
        //   backgroundColor: const Color(0xFF0E0828),
        //   toolbarHeight: height * 0.1,
        //   title: Image.asset(
        //     "assets/images/hoohatext.png",
        //     height: height * 0.05,
        //     width: width * 0.3,
        //   ),
        //   actions: [
        //     Obx(
        //       () => controller.selectedIndex.value == 0
        //           ? Row(
        //               children: [
        //                 SvgPicture.asset(AppImages.basicPlanIcon),
        //                 InkWell(
        //                   onTap: () {},
        //                   child: SvgPicture.asset(AppImages.notificationIcon),
        //                 ),
        //                 SizedBox(width: width * 0.05),
        //                 InkWell(
        //                   onTap: () {},
        //                   child: SvgPicture.asset(AppImages.membershipIcon),
        //                 ),
        //                 SizedBox(width: width * 0.05),
        //                 InkWell(
        //                   onTap: () {},
        //                   child: SvgPicture.asset(AppImages.filterIcon),
        //                 ),
        //                 SizedBox(width: width * 0.05),
        //               ],
        //             )
        //           : SizedBox(),
        //     ),
        //   ],
        // ),
        body: PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          children: controller.pages,
        ),
        bottomNavigationBar: BottomAppBar(
          padding: EdgeInsets.only(top: 6),
          height: height * 0.09,
          color: Color(0xFF0D052E), // Bottom Nav Background color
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
