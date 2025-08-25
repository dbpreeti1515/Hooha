// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:hooha/utils/constants/app_colors.dart';

// class CustomTabBar extends StatelessWidget {
//   final controller = Get.put(TabBarController());
//   final List<Tab> tabs;
//   final List<Widget> tabViews;

//   CustomTabBar({super.key, required this.tabs, required this.tabViews});

//   @override
//   Widget build(BuildContext context) {
//     var mq = MediaQuery.of(context).size;
//     return Column(
//       children: [
//         TabBar(
//           controller: controller.tabController,
//           onTap: controller.changeTab,
//           indicatorColor: Colors.black,
//           labelColor: AppColors.chatPink,
//           unselectedLabelColor: AppColors.background,
//           labelStyle: TextStyle(
//             fontSize: mq.width * .04,
//             fontWeight: FontWeight.w500,
//           ),
//           unselectedLabelStyle: TextStyle(
//             fontSize: mq.width * .04,
//             fontWeight: FontWeight.w500,
//           ),
//           indicatorWeight: 1,
//           indicatorSize: TabBarIndicatorSize.tab,
//           dividerColor: AppColors.lightgrey.withAlpha((.5 * 255).round()),
//           dividerHeight: 2.0,
//           tabs: tabs,
//         ),
//         Expanded(
//           child: TabBarView(
//             controller: controller.tabController,
//             children: tabViews,
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/customTexts/my_text.dart';

class CustomTabBar extends StatelessWidget {
  final List<String> tabs;
  final List<Widget> tabViews;

  CustomTabBar({
    super.key,
    required this.tabs,
    required this.tabViews,
  });

  final TabBarController controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Obx(
      () => Column(
        children: [
          Container(
            height: mq.width * .12,
            margin: EdgeInsets.symmetric(
              horizontal: mq.width * 0.012,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(mq.width * .013),
            ),
            child: Row(
              spacing: mq.width * .02,
              children: List.generate(tabs.length, (index) {
                final isSelected = controller.selectedIndex.value == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.changeTab(index),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.chatBlueGrey,
                        borderRadius: BorderRadius.circular(mq.width * .013),
                      ),
                      child: MySFText(
                        text: tabs[index],
                        color:
                            isSelected ? AppColors.white : AppColors.lightgrey,
                        fontSize: mq.width * .037,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: 16),
          Expanded(child: tabViews[controller.selectedIndex.value]),
        ],
      ),
    );
  }
}

class TabBarController extends GetxController {
  final selectedIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
