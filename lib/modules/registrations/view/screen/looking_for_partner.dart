import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/registrations/controller/reg_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../../routes/app_pages.dart';
import '../../../../utils/components/AppBar/common_app_bar.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/looking_for_partner_controller.dart';
import '../widget/age_range_slider.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_gender_checkbox.dart'; // Assuming MySFText is defined

class LookingForPartner extends StatelessWidget {
  final RegController regController = Get.find();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
                  text: "Tell us who you're looking for.",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical20),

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
                  text: "Age Range",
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
                SizedBox(
                    height: AppSizer.vertical30), // Space before the button
              ],
            ),
          ),
        ),
        floatingActionButton: CustomFloatingActionButton(
          context: context,
          onPressed: () {
            regController.checkPartenerPrefAndNavigate(context);
          },
        ));
  }
}
