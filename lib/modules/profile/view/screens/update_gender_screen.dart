import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/modules/registrations/view/widget/age_range_slider.dart';
import 'package:hooha/modules/registrations/view/widget/custom_gender_checkbox.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_dropdown.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/common/multiple_selection_dropdown.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_list.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class UpdateGenderScreen extends StatelessWidget {
  UpdateGenderScreen({super.key});

  final UpdateProfileController controller = Get.put(UpdateProfileController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.resetToSavedGenderPreferences();
    });
    
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.resetToSavedGenderPreferences();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: CustomAppBar(
            title: "Preferences", context: context, isBackIcon: true , onBackPress: () {
              controller.resetToSavedGenderPreferences();
              context.pop();
            },),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Partner Looking For Heading
                MySFText(
                  text: "Partner Looking For",
                  fontSize: AppSizer.fontSize20,
                  color: AppColors.pink,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: AppSizer.vertical5),
      
                MySFText(
                  text: "Gender",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical2),
                // Gender Checkboxes
                Row(
                  children: [
                    Obx(() => CustomGenderCheckbox(
                          label: "Male",
                          selected:
                              controller.selectedGenders.contains("Male").obs,
                          onTap: () => controller.selectGender('Male'),
                        )),
                    SizedBox(width: AppSizer.horizontal20),
                    Obx(() => CustomGenderCheckbox(
                          label: "Female",
                          selected:
                              controller.selectedGenders.contains("Female").obs,
                          onTap: () => controller.selectGender('Female'),
                        )),
                    SizedBox(width: AppSizer.horizontal20),
                    Obx(() => CustomGenderCheckbox(
                          label: "Others",
                          selected:
                              controller.selectedGenders.contains("Others").obs,
                          onTap: () => controller.selectGender('Others'),
                        )),
                  ],
                ),
                SizedBox(height: AppSizer.vertical20),
      
                MySFText(
                  text: "Age Range",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical2),
                // Age Range Slider
                buildRangeSection(
                  context,
                  controller.rangeValues,
                  controller.minController,
                  controller.maxController,
                  unit: "yrs",
                  minRange: 18,
                  maxRange: 100,
                ),
                SizedBox(height: AppSizer.vertical5),
                MySFText(
                  text: "Select Partner Nationality",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical5),
      
                MultiSelectDropDownWidget(
                  list: AppList.nationality
                      .map((n) => CustomDropdownModel(text: n))
                      .toList(),
                  hint: "Select Partner Nationality",
                  initialSelected: controller.selectedPartnerNationality,
                  onSelected: (selectedOptions, selectedIcons) {
                    controller.selectedPartnerNationality.value = selectedOptions;
                    log(selectedOptions.toString());
                  },
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: CustomElevatedButton(
          text: "Save",
          onPressed: () {
            if ((controller.selectedGenders.isNotEmpty &&
                    controller.selectedPartnerNationality.isNotEmpty)) {
              controller.updateUserPreference(context);
            } else {
              Fluttertoast.showToast(
                msg: "Please select at least one gender and nationality",
              );
            }
          },
          buttonColor: AppColors.primary,
          textColor: AppColors.offWhite,
          buttonWidth: width * .9,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}
