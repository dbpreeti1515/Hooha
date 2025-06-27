import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../../routes/app_pages.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/looking_for_partner_controller.dart';
import '../widget/age_range_slider.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_gender_checkbox.dart'; // Assuming MySFText is defined

class LookingForPartner extends StatelessWidget {
  final GenderController genderController = Get.put(GenderController());

  @override
  Widget build(BuildContext context) {
    // Controllers for min and max age
    double minAge = 18;
    double maxAge = 100;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Controllers for min and max age
    TextEditingController minController = TextEditingController(text: minAge.toString());
    TextEditingController maxController = TextEditingController(text: maxAge.toString());

    Rx<RangeValues> rangeValues = Rx<RangeValues>(RangeValues(minAge, maxAge));

    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.09),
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
                    selected: genderController.maleSelected,
                    onTap: () => genderController.selectGender('Male'),
                  ),
                  SizedBox(width: AppSizer.horizontal20),
                  CustomGenderCheckbox(
                    label: "Female",
                    selected: genderController.femaleSelected,
                    onTap: () => genderController.selectGender('Female'),
                  ),
                  SizedBox(width: AppSizer.horizontal20),
                  CustomGenderCheckbox(
                    label: "Others",
                    selected: genderController.othersSelected,
                    onTap: () => genderController.selectGender('Others'),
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
                rangeValues,
                minController,
                maxController,
                unit: "yrs",
                minRange: 18,
                maxRange: 100,
              ),
              SizedBox(height: AppSizer.vertical30), // Space before the button


            ],
          ),
        ),
      ),
        floatingActionButton: CustomFloatingActionButton(
          onPressed: () {
            context.push(AppRoutes.UPLOAD_PHOTOS_SCREEN);
          },
          padding:  EdgeInsets.symmetric(vertical: height*0.061, horizontal: width*0.05),
          size: 40, context: context, // Optional icon size
        )

    );
  }
}
