// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyIconButton extends StatelessWidget {
  final double width;
  String iconImg;
  Color? color;
  void Function()? onTap;

  MyIconButton({
    super.key,
    required this.width,
    required this.iconImg,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SvgPicture.asset(
        width: width * 0.16,
        iconImg,
      ),
    );
  }
}
