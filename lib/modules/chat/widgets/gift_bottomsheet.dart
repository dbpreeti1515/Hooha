import 'package:flutter/material.dart';
import 'package:hooha/utils/components/tab_bar/custom_tab_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_text.dart';

void showGiftBottomSheet(BuildContext context) {
  final mq = MediaQuery.of(context).size;
  List<String> tabs = ['Gifts', 'Surprise Gift'];

  List<Widget> tabViews = [
    Center(
      child: MyMarkoOneText(
        text: "Completed Orders",
        color: AppColors.white,
        fontWeight: FontWeight.normal,
      ),
    ),
    Center(
      child: MyMarkoOneText(
        text: "Pk Orders",
        color: AppColors.white,
        fontWeight: FontWeight.normal,
      ),
    ),
  ];

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.background,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(mq.width * .075),
      ),
    ),
    builder: (context) {
      return Container(
        height: mq.height * .45,
        padding: EdgeInsets.all(mq.width * .04),
        child: Column(
          children: [
            Container(
              width: mq.width * .15,
              height: mq.height * .005,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(mq.width * .04),
                color: AppColors.lightgrey,
              ),
            ),
            SizedBox(height: mq.height * .02),

            // Tab bar
            Expanded(
              child: CustomTabBar(
                tabs: tabs,
                tabViews: tabViews,
              ),
            ),
          ],
        ),
      );
    },
  );
}
