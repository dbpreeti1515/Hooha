import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../constants/app_colors.dart';

PreferredSize CustomAppBar({
  required String title,
  Icon? leadingIcon,
  List<Widget>? actions,
  required BuildContext context,
  required bool isBackIcon,
  Color backgroundColor = AppColors.background, // default background color
  double elevation = 4.0, // default elevation
  VoidCallback? onBackPress,
}) {
  var height = MediaQuery.sizeOf(context).height;

  return PreferredSize(
    preferredSize: Size.fromHeight(height * 0.08),
    child: Column(
      children: [
        SizedBox(
          height: height * 0.01,
        ),
        AppBar(
          surfaceTintColor: AppColors.background,
          leading: isBackIcon
              ? Padding(
                  padding: EdgeInsets.only(left: AppRes.width * 0.05),
                  child: IconButton(
                      onPressed: onBackPress ?? () => context.pop(),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: AppRes.width * 0.049,
                      )),
                )
              : leadingIcon ?? SizedBox(),
          title: MySFText(
            text: title,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: AppSizer.fontSize18,
          ),
          actions: actions,
          backgroundColor: backgroundColor,
          elevation: 0,
        ),
      ],
    ),
  );
}
