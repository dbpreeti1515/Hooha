import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/common/custom_elevated_button.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../../registrations/view/widget/age_range_slider.dart';
import '../../registrations/view/widget/custom_gender_checkbox.dart';
import '../controller/home_controller.dart';

class FilterBottomSheet extends StatelessWidget {
  final Rx<RangeValues> ageRange = RangeValues(18, 100).obs;
  final RxBool maleSelected = false.obs;
  final RxBool femaleSelected = false.obs;
  final RxBool otherSelected = false.obs;

  final minAgeController = TextEditingController(text: '18');
  final maxAgeController = TextEditingController(text: '100');
  final HomeController filterController = Get.put(HomeController());

  FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Obx(
      () {
        maleSelected.value = filterController.filterGenderList != null &&
            filterController.filterGenderList!.contains("Male");
        femaleSelected.value = filterController.filterGenderList != null &&
            filterController.filterGenderList!.contains("Female");
        otherSelected.value = filterController.filterGenderList != null &&
            filterController.filterGenderList!.contains("Other");
        if (filterController.filterMinTo?.value != null &&
            filterController.filterMinTo!.value != 0) {
          minAgeController.text =
              filterController.filterMinTo?.value.toString() ?? '18';

          maxAgeController.text =
              filterController.filterMaxFrom?.value.toString() ?? '68';
          ageRange.value = RangeValues(
            (filterController.filterMinTo?.value ?? 18).toDouble(),
            (filterController.filterMaxFrom?.value ?? 50).toDouble(),
          );
        }

        return Container(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.06, vertical: height * 0.01),
          decoration: BoxDecoration(
            color: Color(0xFF0B022C),
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(width * 0.06)),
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
                      onTap: () {
                        maleSelected.value = maleSelected.value ? false : true;
                        // femaleSelected.value = false;
                        // otherSelected.value = false;
                      },
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: CustomGenderCheckbox(
                      isFilter: true,
                      label: "Female",
                      selected: femaleSelected,
                      onTap: () {
                        // maleSelected.value = false;
                        femaleSelected.value =
                            femaleSelected.value ? false : true;
                        //otherSelected.value = false;
                      },
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: CustomGenderCheckbox(
                      isFilter: true,
                      label: "Others",
                      selected: otherSelected,
                      onTap: () {
                        // maleSelected.value = false;
                        //femaleSelected.value = false;
                        otherSelected.value =
                            otherSelected.value ? false : true;
                      },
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Apply Button
                  CustomElevatedButton(
                    text: "Apply Filter",
                    buttonWidth: width / 2.4,
                    onPressed: () {
                      print(
                          "***********************************${minAgeController.text} ${maxAgeController.text} ${maleSelected.value} ${femaleSelected.value} ${otherSelected.value}");
                      // Logic for applying filter
                      filterController.profileModel.clear();
                      filterController.isApplyFilter.value = true;
                      filterController.filterMinTo?.value =
                          int.parse(minAgeController.text);
                      filterController.filterMaxFrom?.value =
                          int.parse(maxAgeController.text);
                      List<String> selectedGenders = [];
                      if (maleSelected.value) selectedGenders.add("Male");
                      if (femaleSelected.value) selectedGenders.add("Female");
                      if (otherSelected.value) selectedGenders.add("Other");
                      filterController.filterGenderList?.value =
                          selectedGenders;
                      filterController.fetchMatchedProfiles();

                      Navigator.pop(context);
                    },
                  ),

                  /// Apply Button
                  CustomElevatedButton(
                    text: "Clear All",
                    buttonWidth: width / 2.4,
                    buttonColor: Colors.red,
                    transparent: true,
                    borderColor: Colors.red,
                    onPressed: () {
                      minAgeController.text = '18';
                      maxAgeController.text = '50';
                      ageRange.value = const RangeValues(18, 50);
                      filterController.isApplyFilter.value = false;
                      filterController.filterMinTo?.value = 0;
                      filterController.filterMaxFrom?.value = 0;
                      maleSelected.value = false;
                      femaleSelected.value = false;
                      otherSelected.value = false;
                      filterController.filterGenderList?.clear();
                      filterController.profileModel.clear();
                      filterController.fetchMatchedProfiles();
                      // Logic for applying filter
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),
            ],
          ),
        );
      },
    );
  }
}
