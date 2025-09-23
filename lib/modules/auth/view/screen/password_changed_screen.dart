import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart'; // Import AppSizer
import '../../../../utils/customTexts/my_text.dart'; // Import AppSvg for lock icon

class PasswordChangedScreen extends StatefulWidget {
  const PasswordChangedScreen({super.key});

  @override
  State<PasswordChangedScreen> createState() => _PasswordChangedScreenState();
}

class _PasswordChangedScreenState extends State<PasswordChangedScreen> {
  @override
  Widget build(BuildContext context) {
    var width = AppSizer.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C), // Set background color
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Success icon with message
            SvgPicture.asset(
              AppSvg.ic_correct,
              width: width * .2,
              fit: BoxFit.scaleDown,
            ),
            SizedBox(height: AppSizer.vertical5),
            MyMarkoOneText(
              text: "Password changed",
              fontSize: AppSizer.fontSize20,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),

            SizedBox(height: AppSizer.vertical8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.08),
              child: MySFText(
                text: "Your password has been changed successfully",
                fontSize: AppSizer.fontSize16,
                color: AppColors.white,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ),
            SizedBox(height: AppSizer.vertical20),
            // Button to go back to login screen
            CustomElevatedButton(
              buttonWidth: width * 0.85,
              text: "Back to log in",
              onPressed: () {
                // Handle navigation to login screen
                context.pushReplacement(AppRoutes.SIGNIN_SCREEN);
              },
            ),
          ],
        ),
      ),
    );
  }
}
