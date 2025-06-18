import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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

  MySFText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textDecoration,
    this.textAlign,
    this.maxLines,
    this.fontStyle,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: TextStyle(
        fontFamily : 'SFPro',
        fontSize: fontSize ?? width * 0.038,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontStyle:  fontStyle ?? FontStyle.normal,
        color: color ?? AppColors.subheading,
        decoration: textDecoration ?? TextDecoration.none,
        // height: height ?? (_height > 650 ? _height / 600 : _height / 600),
        // decorationColor: decorationColor
      ),
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 5,
      overflow: TextOverflow.ellipsis,
    );
  }
}