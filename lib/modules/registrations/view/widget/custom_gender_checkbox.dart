import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Assuming MySFText is your custom text widget

import '../../../../utils/constants/app_sizer.dart';

Widget CustomGenderCheckbox({
  required String label,
  required RxBool selected,
  required Function() onTap,
  bool? isFilter = false,
}) {
  return Obx(() {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: AppSizer.horizontal10, vertical: AppSizer.vertical2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            10,
          ),
          border: isFilter == true
              ? null
              : Border.all(
                  color: selected.value
                      ? AppColors.primary
                      : AppColors.white, // Border color based on selection
                  width: 1,
                ),
          color: Colors.transparent, // Background color change on selection
        ),
        child: Row(
          children: [
            isFilter == true
                ? Icon(
                    selected.value
                        ? Icons.check_box
                        : Icons.check_box_outline_blank, // Checkbox icon
                    color: selected.value ? AppColors.primary : AppColors.white,
                  )
                : Icon(
                    selected.value
                        ? Icons.check_box
                        : Icons.check_box_outline_blank, // Checkbox icon
                    color: selected.value ? AppColors.pink : AppColors.white,
                  ),
            SizedBox(width: AppSizer.horizontal5),
            MySFText(
              text: label,
              color: AppColors.white,
              fontSize: AppSizer.fontSize14,
            ),
          ],
        ),
      ),
    );
  });
}
