import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooha/utils/utils.dart';
import '../../../utils/customTexts/my_sf_text.dart';


class CommonSelectWidget extends StatelessWidget {
  final String text;
  final bool isStatic;
  // final String? iconImg;

  const CommonSelectWidget({
    super.key,
    required this.text,
    // this.iconImg,
    this.isStatic = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.035,
        vertical: width * 0.018,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2442),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white24),
      ),
      child: MySFText(
        text: text,
        fontSize: width * 0.033,
        fontWeight: FontWeight.w400,
        color: Colors.white,
      ),
    );
  }
}


class TileWidget extends StatelessWidget {
  final String? iconImg;
  final String? text;
  final bool isZodiac;

  const TileWidget({
    super.key,
    this.iconImg,
    this.text,
    this.isZodiac = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.0045,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          isZodiac
              ? Utils.getZodiacIcon(iconImg ?? '')
              : SvgPicture.asset(
                  iconImg ?? '',
                  height: width * 0.045,
                ),
          SizedBox(width: width * 0.02),
          MySFText(
            text: text ?? '',
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: width * 0.035,
          ),
        ],
      ),
    );
  }
}
