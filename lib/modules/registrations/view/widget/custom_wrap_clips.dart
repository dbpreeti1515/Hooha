import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:hooha/modules/registrations/controller/reg_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

Widget CustomWrapClip({
  required List<String> items,
  required RegController controller,
}) {
  return Wrap(
    spacing: AppSizer.horizontal10, // Horizontal space between items
    runSpacing: AppSizer.vertical10, // Vertical space between items
    children: items.map((item) {
      return Obx(() {
        bool isSelected = controller.selectedEducationLevel.value == item;
        return GestureDetector(
          onTap: () => controller.setSelectedLevel(item),
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: AppSizer.width * 0.04,
                vertical: AppSizer.height * 0.01),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? AppColors.white : Colors.white,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MySFText(
                  text: item,
                  color: isSelected ? AppColors.black : AppColors.white,
                  fontSize:
                      AppSizer.fontSize14, // Dynamically adjusting font size
                ),
                SizedBox(width: 5), // Space between text and the plus icon
                Icon(
                  Icons.add, // The plus icon
                  color: isSelected ? AppColors.black : AppColors.white,
                  size: AppSizer
                      .fontSize14, // Adjusting icon size based on font size
                ),
              ],
            ),
          ),
        );
      });
    }).toList(),
  );
}

Widget CustomWrapClipHobbies({
  required List<String> items,
  required RegController controller,
}) {
  return Wrap(
    spacing: AppSizer.horizontal10, // Horizontal space between items
    runSpacing: AppSizer.vertical10, // Vertical space between items
    children: items.map((item) {
      return Obx(() {
        bool isSelected = controller.selectedHobbies
            .contains(item); // Check if the hobby is selected
        return GestureDetector(
          onTap: () => controller.toggleHobby(item), // Toggle the selection
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: AppSizer.width * 0.04,
                vertical: AppSizer.height * 0.01),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? AppColors.white : Colors.white,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MySFText(
                  text: item,
                  color: isSelected ? AppColors.black : AppColors.white,
                  fontSize:
                      AppSizer.fontSize14, // Dynamically adjusting font size
                ),
              ],
            ),
          ),
        );
      });
    }).toList(),
  );
}
