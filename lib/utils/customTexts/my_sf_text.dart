import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class MySFText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextDecoration? textDecoration;
  final TextAlign? textAlign;
  final int? maxLines;
  final FontStyle? fontStyle;
  final bool? softWrap;

  const MySFText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textDecoration,
    this.textAlign,
    this.maxLines,
    this.fontStyle,
    this.softWrap,
  });

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'SFPro',
        fontSize: fontSize ?? width * 0.038,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontStyle: fontStyle ?? FontStyle.normal,
        color: color ?? AppColors.subheading,
        decoration: textDecoration ?? TextDecoration.none,
        // height: height ?? (_height > 650 ? _height / 600 : _height / 600),
        // decorationColor: decorationColor
      ),
      softWrap: softWrap ?? false,
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 5,
      overflow: TextOverflow.ellipsis,
    );
  }
}


class MyClickableText extends StatelessWidget {
  final double fontSize;
  final Function onPrivacyPolicyTap;
  final Function onCookiesPolicyTap;

  const MyClickableText({
    super.key,
    required this.fontSize,
    required this.onPrivacyPolicyTap,
    required this.onCookiesPolicyTap,
  });


  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: 'By tapping "Sign in", you agree to our Terms. Learn how we process your data in our ',
        style: TextStyle(
          fontSize: fontSize,
          color: Colors.white, 
        ),
        children: [
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(
              fontSize: fontSize,
              color: AppColors.primary, 
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = onPrivacyPolicyTap as GestureTapCallback?,
          ),
          TextSpan(
            text: ' and ',
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.white,  
            ),
          ),
          TextSpan(
            text: 'Term & Conditions.',
            style: TextStyle(
              fontSize: fontSize,
              color: AppColors.primary,  
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = onCookiesPolicyTap as GestureTapCallback?,
          ),
        ],
      ),
    );
  }
}