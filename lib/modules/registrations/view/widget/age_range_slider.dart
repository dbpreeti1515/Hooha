import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/customTexts/my_sf_text.dart';

Widget buildRangeSection(
  BuildContext context,
  Rx<RangeValues> rangeValues,
  TextEditingController minController,
  TextEditingController maxController, {
  required String unit,
  required double minRange,
  required double maxRange,
}) {
  final width = MediaQuery.of(context).size.width;
  // final height = MediaQuery.of(context).size.height;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Obx(() => SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: Colors.grey.shade300,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withOpacity(0.2),
              valueIndicatorColor: AppColors.primary,
              valueIndicatorTextStyle: const TextStyle(color: Colors.white),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
              valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
            ),
            child: RangeSlider(
              values: rangeValues.value,
              min: minRange,
              max: maxRange,
              divisions: (maxRange - minRange).toInt(),
              labels: RangeLabels(
                '${rangeValues.value.start.toStringAsFixed(0)} $unit',
                '${rangeValues.value.end.toStringAsFixed(0)} $unit',
              ),
              onChanged: (RangeValues values) {
                rangeValues.value = values;
                minController.text = '${values.start.toStringAsFixed(0)}';
                maxController.text = '${values.end.toStringAsFixed(0)}';
              },
            ),
          )),
      // Displaying the labels below the slider
      Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MySFText(
              text: "18 $unit",
              color: AppColors.white,
              fontSize: AppSizer.fontSize13,
            ),
            MySFText(
              text: "100 $unit",
              color: AppColors.white,
              fontSize: AppSizer.fontSize13,
            ),
          ],
        ),
      ),
    ],
  );
}
