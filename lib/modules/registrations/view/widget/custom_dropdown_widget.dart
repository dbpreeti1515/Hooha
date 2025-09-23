import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

Widget CustomDropdownRadioButton({
  required RxBool value,
  required String label,
  required Function() onTap,
}) {
  return Obx(
    () => GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), // Rounded corners
          border: Border.all(
            color: AppColors.white, // Border color for the box
          ),
        ),
        padding: EdgeInsets.symmetric(
            horizontal: 15, vertical: 10), // Padding inside the button
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Circle indicating radio button status
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: value.value
                      ? AppColors.pink
                      : Colors.grey, // Border color when selected
                  width: 2,
                ),
              ),
              child: Padding(
                  padding: const EdgeInsets.all(1.0),
                  child: Icon(
                    Icons.circle, // Filled circle when selected
                    color: value.value ? AppColors.pink : Colors.grey,
                    size: 15,
                  )),
            ),
            SizedBox(width: 10), // Space between the radio button and the label
            MySFText(
              color: AppColors.white, // Text color remains white
              fontSize: AppSizer.fontSize14,
              text: label,
            ),
          ],
        ),
      ),
    ),
  );
}

Widget CustomRadioButtonFullWidth({
  required RxBool value,
  required String label,
  required Function() onTap,
}) {
  var width = AppSizer.width;
  // var height = AppSizer.height;
  return Obx(
    () => GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.9,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), // Rounded corners
          border: Border.all(
            color: Colors.grey, // Border color for the box
          ),
        ),
        padding: EdgeInsets.symmetric(
            horizontal: 17, vertical: 12), // Padding inside the button
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Circle indicating radio button status
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: value.value
                      ? AppColors.pink
                      : Colors.grey, // Border color when selected
                  width: 2,
                ),
              ),
              child: Padding(
                  padding: const EdgeInsets.all(1.0),
                  child: Icon(
                    Icons.circle, // Filled circle when selected
                    color: value.value ? AppColors.pink : Colors.grey,
                    size: 15,
                  )),
            ),
            SizedBox(width: 10), // Space between the radio button and the label
            MySFText(
              color: AppColors.white, // Text color remains white
              fontSize: AppSizer.fontSize14,
              text: label,
            ),
          ],
        ),
      ),
    ),
  );
}
