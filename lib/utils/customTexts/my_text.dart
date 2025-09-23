import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class MySubheadingText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextDecoration? textDecoration;
  final TextAlign? textAlign;
  final int? maxLines;
  final FontStyle? fontStyle;

  const MySubheadingText({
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
    // var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.lato(
        fontSize: fontSize ?? width * 0.038,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontStyle: fontStyle ?? FontStyle.normal,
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

class MyHeadingText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final Color? color;
  final TextDecoration? textDecoration;
  final TextAlign? textAlign;
  final int? maxLines;

  const MyHeadingText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.color,
    this.textDecoration,
    this.textAlign,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.merriweather(
        fontSize: fontSize ?? width * 0.064,
        fontWeight: fontWeight ?? FontWeight.w700,
        fontStyle: fontStyle ?? FontStyle.normal,
        color: color ?? AppColors.white,
        decoration: textDecoration ?? TextDecoration.none,
        // height: height ?? (_height > 650 ? _height / 600 : _height / 600),
        // decorationColor: decorationColor
      ),
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class MyMarkoOneText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final Color? color;
  final TextDecoration? textDecoration;
  final TextAlign? textAlign;
  final int? maxLines;

  const MyMarkoOneText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.color,
    this.textDecoration,
    this.textAlign,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.markoOne(
        fontSize: fontSize ?? width * 0.064,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontStyle: fontStyle ?? FontStyle.normal,
        color: color ?? AppColors.white,
        decoration: textDecoration ?? TextDecoration.none,
        // height: height ?? (_height > 650 ? _height / 600 : _height / 600),
        // decorationColor: decorationColor
      ),
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
