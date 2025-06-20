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
    return Obx(() {
      final index = controller.selectedIndex.value;

      /// Hide AppBar completely for Chat Screen (index == 3)
      if (index == 3) return const PreferredSize(child: SizedBox(), preferredSize: Size.zero);

      return AppBar(
        backgroundColor: const Color(0xFF0B022C),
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
            if (index != 4)
              SvgPicture.asset(AppImages.basicPlanIcon),
          ],
        ),
        actions: [
          Row(
            children: [
              const SizedBox(width: 12),

              /// Notification Icon (Visible in all except Chat)
              if (index != 3)
                InkWell(
                  onTap: () {},
                  child: SvgPicture.asset(
                    AppImages.notificationIcon,
                  ),
                ),

              SizedBox(width: width * 0.025),

              /// Filter Icon (Only Home screen)
              if (index == 0)
                InkWell(
                  onTap: () {},
                  child: SvgPicture.asset(
                    AppImages.filterIcon,
                  ),
                ),

              if (index == 4)
                SizedBox(width: width * 0.025),

              /// Membership Icon (Only Profile screen)
              if (index == 4)
                InkWell(
                  onTap: () {},
                  child: SvgPicture.asset(
                    AppImages.membershipIcon,
                    // height: height * 0.03,
                    // width: height * 0.03,
                  ),
                ),

              SizedBox(width: width * 0.05),

              /// Settings Icon (Only Profile screen)
              if (index == 4)
                InkWell(
                  onTap: () {},
                  child: SvgPicture.asset(
                    AppImages.settingIcon,
                    height: height * 0.03,
                    width: height * 0.03,
                  ),
                ),

              if (index == 4)
                SizedBox(width: width * 0.03),
            ],
          ),
        ],
      );
    });
  }

  @override
  Size get preferredSize => Size.fromHeight(height * 0.1);
}

