import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

Widget educationSelection({
  required List<String> items,
  required UpdateProfileController controller,
}) {
  return Wrap(
    spacing: AppSizer.horizontal10,
    runSpacing: AppSizer.vertical10,
    children: items.map((item) {
      return Obx(() {
        bool isSelected = controller.selectedEducationLevel.value == item;
        return GestureDetector(
          onTap: () => controller.setSelectedLevel(item),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizer.width * 0.04,
              vertical: AppSizer.height * 0.01,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: AppColors.white,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MySFText(
                  text: item,
                  color: isSelected ? AppColors.black : AppColors.white,
                  fontSize: AppSizer.fontSize14,
                ),
                SizedBox(width: 5),
                Icon(
                  Icons.add,
                  color: isSelected ? AppColors.black : AppColors.white,
                  size: AppSizer.fontSize14,
                ),
              ],
            ),
          ),
        );
      });
    }).toList(),
  );
}
