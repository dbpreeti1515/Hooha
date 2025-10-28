import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/registrations/controller/reg_controller.dart';
import 'package:hooha/modules/registrations/view/widget/max_photo_bottom_sheet.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/subscription_manage_utils.dart';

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

Widget customWrapClipHobbies(
  BuildContext context, {
  required List<String> items,
  required RegController controller,
  // int? maxAllowed, // pass max allowed if needed
}) {
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();
  return Wrap(
    spacing: AppSizer.horizontal10,
    runSpacing: AppSizer.vertical10,
    children: items.map((item) {
      return Obx(() {
        bool isSelected = controller.selectedHobbies.contains(item);
        final planName = currentUserController.userModel.value?.data?.planName;
        final maxAllowed = SubscriptionManageUtils.getMaxHobbies(planName);
        // Disable unselected items if max reached
        bool isDisabled = !isSelected &&
            maxAllowed != null &&
            controller.selectedHobbies.length >= maxAllowed;

        return Opacity(
          opacity: isDisabled ? 0.5 : 1.0,
          child: GestureDetector(
            onTap: isDisabled
                ? () {
                    // Show message if user tries to select more than allowed
                    maxPhotoBottomSheet(
                      context,
                      selectedCount: controller.selectedHobbies.length.toString(),
                      count: maxAllowed,
                      type: 'Hobbies',
                      reason: "But you're more than just $maxAllowed vibes.",
                      message: "to unlock more & find your true tribe.",
                      onTap: () {
                        context.pop();
                        context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
                          "origin": "hobbies",
                        });
                      },
                      gotItOnTap: () {
                        context.pop();
                        context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
                          "origin": "hobbies",
                        });
                      },
                    );
                  }
                : () => controller.toggleHobby(item),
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
                    fontSize: AppSizer.fontSize14,
                  ),
                ],
              ),
            ),
          ),
        );
      });
    }).toList(),
  );
}
