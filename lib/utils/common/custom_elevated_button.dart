import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../customTexts/my_text.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool? transparent;
  final bool? isLoading;
  final double? borderRadius;
  final double? buttonWidth;
  final Color? buttonColor;
  final Color? borderColor;
  final Color? textColor;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.transparent,
    this.isLoading = false,
    this.borderRadius,
    this.buttonWidth,
    this.buttonColor,
    this.borderColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: transparent == true
            ? Colors.transparent
            : buttonColor ?? AppColors.primary,
        elevation: 0,
        fixedSize: Size(buttonWidth ?? width, height * 0.06),
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? width * 0.03),
          side: BorderSide(
            color: transparent == true
                ? borderColor ?? AppColors.border
                : AppColors.primary,
            width: 2.0,
          ),
        ),
      ),
      onPressed: isLoading == true ? null : onPressed,
      child: isLoading == true
          ? const CircularProgressIndicator()
          : MySubheadingText(
              text: text,
              color: textColor ?? AppColors.white,
              fontSize: width * 0.044,
              fontWeight: FontWeight.w600,
            ),
    );
  }
}
