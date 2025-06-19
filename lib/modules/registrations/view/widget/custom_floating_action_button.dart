import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_colors.dart'; // Assuming AppColors is defined in your project

Widget CustomFloatingActionButton({
  required Function()? onPressed,
  EdgeInsetsGeometry? padding,
  double? size,
  required BuildContext context
}) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  // Default padding and size values if not provided
  final defaultPadding = EdgeInsets.symmetric(vertical: height * 0.061, horizontal: width * 0.05);
  final defaultSize = width * 0.09;

  return Padding(
    padding: padding ?? defaultPadding, // Use provided padding or default
    child: FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: Icon(
        Icons.navigate_next_sharp,
        color: AppColors.white,
        size: size ?? defaultSize, // Use provided size or default
      ),
    ),
  );
}
