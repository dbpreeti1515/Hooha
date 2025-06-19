import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../utils/constants/app_images.dart';
import '../controllers/bottomNavigationBarController.dart';

class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final double width;

  DashboardAppBar({
    required this.height,
    required this.width,
    super.key,
  });

  final controller = NavigationMenuController.instance;

  @override
  Widget build(BuildContext context) {
    return controller.selectedIndex.value == 3
        ? const SizedBox.shrink()
        : AppBar(
            backgroundColor: const Color(0xFF0E0828),
            automaticallyImplyLeading: false,
            toolbarHeight: height * 0.1,
            titleSpacing: 16,
            title: Row(
              children: [
                Image.asset(
                  "assets/images/hoohatext.png",
                  height: height * 0.04,
                ),
                const SizedBox(width: 4),
                SvgPicture.asset(AppImages.basicPlanIcon),
              ],
            ),
            actions: [
              Obx(() {
                controller.selectedIndex.value;
                return Row(
                  children: [
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () {},
                      child: SvgPicture.asset(
                        AppImages.notificationIcon,
                        height: height * 0.03,
                        width: height * 0.03,
                      ),
                    ),
                     SizedBox(width: width * 0.02),
                    InkWell(
                      onTap: () {},
                    child: controller.selectedIndex.value == 4
                        ? InkWell(
                            onTap: () {},
                            child: SvgPicture.asset(
                              AppImages.membershipIcon,
                              height: height * 0.03,
                              width: height * 0.03,
                            ),
                          )
                        : SizedBox(),
                    ),
                    SizedBox(width: width * 0.02),
                    InkWell(
                      onTap: () {},
                      child: SvgPicture.asset(
                        AppImages.filterIcon,
                        height: height * 0.03,
                        width: height * 0.03,
                      ),
                    ),
                    SizedBox(width: width * 0.02),
                  ],
                );
              }),
            ],
          );
  }

  @override
  Size get preferredSize => Size.fromHeight(height * 0.1);
}
