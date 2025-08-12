import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Importing MySFText


import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Importing MySFText

Widget CustomUnboundedTextField({
  required TextEditingController controller,
  required String hintText,
  int? maxLines,
  required int maxCharacters,
  required String maxLengthText,
  Function(String)? onChanged,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Using TextField but displaying hint using MySFText
      TextField(
        controller: controller,
        maxLines: maxLines,
        onChanged: onChanged,
        inputFormatters: [
          LengthLimitingTextInputFormatter(maxCharacters),
        ],
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppColors.white,
            fontSize: AppSizer.fontSize13,  // Decreased font size for hint text
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.white),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary),
          ),
        ),
        style: TextStyle(
          color: AppColors.white,
          fontSize: AppSizer.fontSize14,  // Decreased font size for input text
        ),
      ),
      SizedBox(height: 5),

      // Using MySFText for maxLengthText with decreased font size
      Align(
        alignment: Alignment.centerRight,
        child: MySFText(
          text: maxLengthText,
          fontSize: AppSizer.fontSize12,  // Decreased font size for maxLengthText
          color: AppColors.white,
        ),
      ),
    ],
  );
}


// Widget CustomUnboundedTextField({
//   required TextEditingController controller,
//   required String hintText,
//   int? maxLines,
//   required String maxLengthText,
// }) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       // Using TextField but displaying hint using MySFText
//       TextField(
//         controller: controller,
//         maxLines: maxLines,
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: TextStyle(
//             color: AppColors.white,
//             fontSize: AppSizer.fontSize13,  // Decreased font size for hint text
//           ),
//           enabledBorder: UnderlineInputBorder(
//             borderSide: BorderSide(color: AppColors.white),
//           ),
//           focusedBorder: UnderlineInputBorder(
//             borderSide: BorderSide(color: AppColors.primary),
//           ),
//
//         ),
//         style: TextStyle(
//           color: AppColors.white,
//           fontSize: AppSizer.fontSize14,  // Decreased font size for input text
//         ),
//
//       ),
//       SizedBox(height: 5),
//
//       // Using MySFText for maxLengthText with decreased font size
//       Align(
//         alignment: Alignment.centerRight,
//         child: MySFText(
//           text: maxLengthText,
//           fontSize: AppSizer.fontSize12,  // Decreased font size for maxLengthText
//           color: AppColors.white,
//         ),
//       ),
//     ],
//   );
// }
