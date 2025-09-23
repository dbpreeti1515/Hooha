import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_sizer.dart';

import '../constants/app_colors.dart';
import '../customTexts/my_text.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool? transparent;
  final bool? isLoading;
  final double? borderRadius;
  final double? buttonWidth;
  final double? buttonHeight;
  final Color? buttonColor;
  final Color? borderColor;
  final Color? textColor;
  final double? textSize;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.transparent,
    this.isLoading = false,
    this.borderRadius,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonColor,
    this.borderColor,
    this.textColor,
    this.textSize,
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
        fixedSize: Size(buttonWidth ?? width, buttonHeight ?? height * 0.06),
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
              fontSize: textSize ?? width * 0.044,
              fontWeight: FontWeight.w600,
            ),
    );
  }
}

class ReusableButton extends StatelessWidget {
  final VoidCallback onTap; // Function to execute when tapped
  final double? height; // Button height
  final double? width; // Button width
  final String text; // Button text
  final Color backgroundColor; // Background color
  final Color textColor; // Text color
  final double borderRadius; // Border radius
  final TextStyle? textStyle; // Optional text style
  final BorderSide? borderSide; // Optional border style
  final IconData? iconData;
  final Widget? imageUrl;

  const ReusableButton({
    super.key,
    required this.onTap,
    this.height,
    this.width,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius = 50.0,
    this.textStyle,
    this.borderSide,
    this.iconData, this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
          border: borderSide != null
              ? Border.fromBorderSide(borderSide!)
              : Border.all(color: backgroundColor, width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconData != null
                ? Row(
                    children: [
                      Icon(
                        iconData,
                        color: textColor,
                        size: width! * .15,
                      ),
                      SizedBox(width: width! * .05),
                    ],
                  )
                : imageUrl != null ?
                 Row(
                    children: [
                      imageUrl!,
                      SizedBox(width: width! * .05),
                    ],
                  ) : SizedBox.shrink(),
            MySubheadingText(
              text: text,
              color: textColor,
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}
