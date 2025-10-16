import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/registrations/controller/reg_controller.dart';
import 'package:hooha/utils/common/custom_dropdown.dart';
import 'package:hooha/utils/common/multiple_selection_dropdown.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_list.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../utils/components/AppBar/common_app_bar.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../widget/age_range_slider.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_gender_checkbox.dart'; // Assuming MySFText is defined

class LookingForPartner extends StatelessWidget {
  // final RegController regController = Get.put(RegController());

  final RegController regController = Get.find();

  final AppStatusController appStatusController = Get.find();
  // Get.find();

  LookingForPartner({super.key});

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    var appStatus = appStatusController.appStatus.value?.data?.appStatus;

    return Scaffold(
        backgroundColor: Color(0xFF0B022C),
        appBar: CommonAppBar(title: " ", showBack: true),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Icon
                Row(
                  children: [
                    MyMarkoOneText(
                      text: "Your Preference?",
                      fontSize: AppSizer.fontSize22,
                      color: AppColors.white,
                    ),
                    SizedBox(width: AppSizer.horizontal10),
                    SvgPicture.asset(
                      AppSvg.ic_circular_stars,
                      width: AppSizer.width * 0.03,
                      height: AppSizer.height * 0.03,
                    ),
                  ],
                ),
                SizedBox(height: AppSizer.vertical5),
                MySFText(
                  text: appStatus == true
                      ? "Tell us whome you wanted to connect with."
                      : "Tell us who you're looking for.",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical20),

                // Partner Looking For Heading
                MySFText(
                  text: appStatus == true
                      ? "Friends Looking For"
                      : "Partner Looking For",
                  fontSize: AppSizer.fontSize20,
                  color: AppColors.pink,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: AppSizer.vertical5),

                Row(
                  children: [
                    MySFText(
                      text: "Gender",
                      fontSize: AppSizer.fontSize14,
                      color: AppColors.white,
                    ),
                    SizedBox(width: AppSizer.horizontal5),
                    appStatus == true
                        ? MySFText(
                            text: "(Required for app functionality)",
                            fontSize: AppSizer.fontSize14,
                            color: AppColors.white,
                          )
                        : SizedBox.shrink(),
                  ],
                ),
                SizedBox(height: AppSizer.vertical2),
                // Gender Checkboxes
                Row(
                  children: [
                    CustomGenderCheckbox(
                      label: "Male",
                      selected: regController.maleSelected,
                      onTap: () => regController.selectGender('Male'),
                    ),
                    SizedBox(width: AppSizer.horizontal20),
                    CustomGenderCheckbox(
                      label: "Female",
                      selected: regController.femaleSelected,
                      onTap: () => regController.selectGender('Female'),
                    ),
                    SizedBox(width: AppSizer.horizontal20),
                    CustomGenderCheckbox(
                      label: "Others",
                      selected: regController.othersSelected,
                      onTap: () => regController.selectGender('Others'),
                    ),
                  ],
                ),
                SizedBox(height: AppSizer.vertical20),

                MySFText(
                      text: "Age Range :",
                      fontSize: AppSizer.fontSize14,
                      color: AppColors.white,
                    ),
                SizedBox(height: AppSizer.vertical2),
                // Age Range Slider
                buildRangeSection(
                  context,
                  regController.rangeValues,
                  regController.minController,
                  regController.maxController,
                  unit: "yrs",
                  minRange: 18,
                  maxRange: 99,
                ),
                SizedBox(height: AppSizer.vertical20),

                MySFText(
                  text: appStatus == true
                      ? "Select Friends Nationality (Optional)"
                      : "Select Partner Nationality",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical5),
                // Obx(() {
                //   return
                MultiSelectDropDownWidget(
                  list: AppList.nationality
                      .map((nationality) =>
                          CustomDropdownModel(text: nationality))
                      .toList(),
                  hint: appStatus == true
                      ? "Select Friends Nationality"
                      : "Select Partner Nationality",
                  onSelected: (selectedOptions, selectedIcons) {
                    regController.selectedPartnerNationality.value =
                        selectedOptions;
                  },
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: CustomFloatingActionButton(
          context: context,
          onPressed: appStatus == true
              ? () {
                  regController.checkPartenerPrefAndNavigateOptional(context);
                }
              : () {
                  regController.checkPartenerPrefAndNavigate(context);
                },
        ));
  }
}
