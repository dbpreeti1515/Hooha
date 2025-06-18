import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_colors.dart';

Widget CustomUnboundedTextField({
  required TextEditingController controller,
  required String hintText,
  int? maxLines,
  required String maxLengthText,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.white),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.white),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary),
          ),
        ),
        style: TextStyle(color: AppColors.white),
      ),
      SizedBox(height: 5),
      Text(
        maxLengthText,
        style: TextStyle(color: AppColors.white, fontSize: 12),
      ),
    ],
  );
}
