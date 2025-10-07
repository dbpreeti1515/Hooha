import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';

import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_sf_text.dart';
import '../../../../utils/customTexts/my_text.dart';

void maxPhotoBottomSheet(BuildContext context,
    {required String type,
    String? reason,
    String? message,
    required int count,
    String? selectedCount
   ,required VoidCallback? onTap}) {
  final height = MediaQuery.of(context).size.height;
  final width = MediaQuery.of(context).size.width;

  // final gradient = LinearGradient(
  //   begin: Alignment.centerLeft,
  //   end: Alignment.centerRight,
  //   stops: const [0.0, 0.29, 0.63, 1.0],
  //   colors: const [
  //     Color(0xFF5F3AFF),
  //     Color(0xFFFC5E9B),
  //     Color(0xFF5F3AFF),
  //     Color(0xFFFC5E9B),
  //   ],
  // );

  showModalBottomSheet(
    context: context,
    isDismissible: false,
    enableDrag: false,
    backgroundColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
    ),
    builder: (BuildContext context) {
      return SafeArea(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xFF1C1C3D),
            borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppSvg.ic_camera,
                    width: AppSizer.width * 0.03,
                    height: AppSizer.height * 0.03,
                  ),
                  SizedBox(width: AppSizer.horizontal10),
                  MyMarkoOneText(
                    text: "That's a wrap!",
                    fontSize: AppSizer.fontSize22,
                    color: AppColors.white,
                  ),
                ],
              ),
              SizedBox(height: 20),
              MySFText(
                text: "You've added $selectedCount $type !",
                color: Colors.white,
                fontSize: AppSizer.fontSize16,
              ),
              MySFText(
                text: reason ?? "But you're more than just $count good angles.",
                color: Colors.white,
                fontSize: AppSizer.fontSize16,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MySFText(
                    text: "Upgrade  ",
                    color: AppColors.pink,
                    fontSize: AppSizer.fontSize16,
                    textAlign: TextAlign.center,
                  ),
                  MySFText(
                    text: message ?? "to add more pics, get more matches",
                    color: Colors.white,
                    fontSize: AppSizer.fontSize16,
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                width: width * 0.9,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFB24BF3), Color(0xFFF666A1)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(width * 0.03),
                ),
                child: ElevatedButton(
                  onPressed: onTap,
                  // onPressed: () {
                    // context.pop();
                    // context.push(AppRoutes.SUBSCRIPTION_SCREEN);
                    
                  // },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * 0.03),
                    ),
                  ),
                  child: MySFText(
                    text: "Tap to Upgrade and glow up your Profile",
                    color: Colors.white,
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 15),
              CustomElevatedButton(
                  text: "Not now, may be later!",
                  onPressed: () {
                    context.pop();
                  },
                  borderColor: AppColors.primary,
                  buttonColor: Colors.transparent,
                  textColor: AppColors.white,
                  buttonWidth: width * 0.9),
              SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}
