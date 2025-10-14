import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/utils.dart';
import '../../../utils/constants/app_images.dart';
import '../../home/widgets/filter_bottom_sheet.dart';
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
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();

      final AppStatusController appStatusController = Get.find<AppStatusController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final index = controller.selectedIndex.value;

      /// Hide AppBar completely for Chat Screen (index == 3)
      if (index == 3) {
        return const PreferredSize(preferredSize: Size.zero, child: SizedBox());
      }

      return AppBar(
        backgroundColor: const Color(0xFF0B022C),
        automaticallyImplyLeading: false,
        toolbarHeight: height * 0.1,
        titleSpacing: 16,
        title: Row(
          children: [
            Image.asset(
              "assets/images/hoohatext.png",
              height: height * 0.03,
            ),
            SizedBox(width: width * 0.02),
            // if (index != 4 && appStatusController.appStatus.value?.data?.appStatus == false)
              // SvgPicture.asset(AppImages.basicPlanIcon),
              MembershipUtils.getMembershipIcon(
                  currentUserController.userModel.value?.data?.planName ??
                      "Basic",
                  height: height * 0.03,
                  width: height * 0.03),
          ],
        ),
        actions: [
          Row(
            children: [
              const SizedBox(width: 12),

              /// Notification Icon (Visible in all except Chat)
              if (index != 3)
                InkWell(
                  onTap: () {
                    context.push(AppRoutes.NOTIFICATION_SCREEN);
                  },
                  child: SvgPicture.asset(
                    AppImages.notificationIcon,
                  ),
                ),

              SizedBox(width: width * 0.025),

              /// Filter Icon (Only Home screen)
              if (index == 0)
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => FilterBottomSheet(),
                    );
                  },
                  child: SvgPicture.asset(
                    AppImages.filterIcon,
                  ),
                ),

              if (index == 4) SizedBox(width: width * 0.025),

              /// Membership Icon (Only Profile screen)
              if (index == 4 ) // && appStatusController.appStatus.value?.data?.appStatus == false
                InkWell(
                  onTap: () {
                    context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {"origin": "profile"});
                  },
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
                  onTap: () {
                    context.push(AppRoutes.SETTING_SCREEN);
                  },
                  child: SvgPicture.asset(
                    AppImages.settingIcon,
                    height: height * 0.03,
                    width: height * 0.03,
                  ),
                ),

              if (index == 4) SizedBox(width: width * 0.03),
            ],
          ),
        ],
      );
    });
  }

  @override
  Size get preferredSize => Size.fromHeight(height * 0.1);
}
