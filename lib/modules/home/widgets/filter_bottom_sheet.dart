import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/common/custom_elevated_button.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../../registrations/view/widget/age_range_slider.dart';
import '../../registrations/view/widget/custom_gender_checkbox.dart';

class FilterBottomSheet extends StatelessWidget {
  final Rx<RangeValues> ageRange = RangeValues(18, 50).obs;
  final RxBool maleSelected = true.obs;
  final RxBool femaleSelected = true.obs;
  final RxBool otherSelected = true.obs;

  final minAgeController = TextEditingController(text: '18');
  final maxAgeController = TextEditingController(text: '50');

  FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.06, vertical: height * 0.01),
      decoration: BoxDecoration(
        color: Color(0xFF0B022C),
        borderRadius: BorderRadius.vertical(top: Radius.circular(width * 0.06)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle and close row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 5,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.grey.shade600,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MySFText(
                text: 'Filters',
                color: AppColors.white,
                fontSize: width * 0.045,
                fontWeight: FontWeight.w600,
              ),
              InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(Icons.close, color: Colors.white),
              ),
            ],
          ),
          SizedBox(height: height * 0.03),

          /// Gender Section
          Align(
            alignment: Alignment.centerLeft,
            child: MySFText(
              text: 'Gender',
              color: AppColors.white,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: height * 0.015),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomGenderCheckbox(
                  isFilter: true,
                  label: "Male",
                  selected: maleSelected,
                  onTap: () => maleSelected.value = !maleSelected.value,
                ),
              ),
              SizedBox(width: width * 0.03),
              Expanded(
                child: CustomGenderCheckbox(
                  isFilter: true,
                  label: "Female",
                  selected: femaleSelected,
                  onTap: () => femaleSelected.value = !femaleSelected.value,
                ),
              ),
              SizedBox(width: width * 0.03),
              Expanded(
                child: CustomGenderCheckbox(
                  isFilter: true,
                  label: "Others",
                  selected: otherSelected,
                  onTap: () => otherSelected.value = !otherSelected.value,
                ),
              ),
            ],
          ),

          SizedBox(height: height * 0.03),

          /// Age Range Section
          Align(
            alignment: Alignment.centerLeft,
            child: MySFText(
              text: 'Age Range',
              color: AppColors.white,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: height * 0.01),
          buildRangeSection(
            context,
            ageRange,
            minAgeController,
            maxAgeController,
            unit: 'yrs',
            minRange: 18,
            maxRange: 100,
          ),

          SizedBox(height: height * 0.04),

          /// Apply Button
          CustomElevatedButton(
            text: "Apply Filter",
            onPressed: () {
              // Logic for applying filter
              Navigator.pop(context);
            },
          ),

          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}
