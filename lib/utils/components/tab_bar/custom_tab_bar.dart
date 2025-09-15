import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class CustomTabBar extends StatelessWidget {
  final List<String> tabs;
  final List<Widget> tabViews;
  final double? spacing;
  final double? tabHeight;
  final BorderRadiusGeometry? borderRadius;
  final bool isLikedBy;
  CustomTabBar({
    super.key,
    required this.tabs,
    required this.tabViews,
    this.spacing,
    this.tabHeight,
    this.borderRadius,
    this.isLikedBy = false,
  });

  final TabBarController controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Obx(
      () => Column(
        children: [
          Container(
            height: tabHeight ?? mq.width * .09,
            width: mq.width * .9,
            decoration: BoxDecoration(
            color: isLikedBy ?  AppColors.chatBlueGrey : Colors.transparent,
            borderRadius: BorderRadius.circular(mq.width * .013)
            ),
            margin: EdgeInsets.symmetric(
              horizontal: mq.width * 0.005,
            ),
            child: Row(
              spacing: spacing ?? mq.width * .05,
              children: List.generate(tabs.length, (index) {
                final isSelected = controller.selectedIndex.value == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.changeTab(index),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isLikedBy
                            ? isSelected
                                ? AppColors.white
                                : AppColors.chatBlueGrey
                            : AppColors.chatBlueGrey,
                        borderRadius: borderRadius ??
                            BorderRadius.circular(mq.width * .013),
                      ),
                      child: MySFText(
                        text: tabs[index],
                        color: isLikedBy && isSelected
                            ? AppColors.black
                            : isSelected
                                ? AppColors.white
                                : isLikedBy ? AppColors.white : AppColors.lightgrey,
                        fontSize: mq.width * .037,
                        fontWeight: isLikedBy ? FontWeight.w500 : FontWeight.w600,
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
