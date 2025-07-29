import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/common/my_text_field.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizer.dart'; // Import AppSizer
import '../../../../utils/constants/app_text.dart';
import '../../../../utils/customTexts/my_text.dart'; // Import AppSvg for lock icon

class PasswordChangedScreen extends StatefulWidget {
  const PasswordChangedScreen({super.key});

  @override
  _PasswordChangedScreenState createState() => _PasswordChangedScreenState();
}

class _PasswordChangedScreenState extends State<PasswordChangedScreen> {
  @override
  Widget build(BuildContext context) {
    // Get height and width from AppSizer
    var height = AppSizer.height;
    var width = AppSizer.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C), // Set background color
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Success icon with message
            SvgPicture.asset(AppSvg.ic_correct),

            SizedBox(height: AppSizer.vertical20),

            // Password changed message
            MyMarkoOneText(
              text: "Password changed",
              fontSize: AppSizer.fontSize20,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),

            SizedBox(height: AppSizer.vertical10),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: width*0.05),
              child: MySFText(
                text: "Your password has been changed successfully",
                fontSize: AppSizer.fontSize16,
                color: AppColors.white,
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: AppSizer.vertical30),

            // Button to go back to login screen
            Padding(
              padding: EdgeInsets.only(bottom: AppSizer.vertical30, left: AppSizer.horizontal15, right: AppSizer.horizontal15),
              child: CustomElevatedButton(
                text: "Back to log in",
                onPressed: () {
                  // Handle navigation to login screen
                  context.pushReplacement(AppRoutes.SIGNIN_SCREEN);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
