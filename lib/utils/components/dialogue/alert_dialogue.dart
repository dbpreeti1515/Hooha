import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class AlertMessege {
  static void showAlert(
    BuildContext context,
      {required String imageIcon,
      required String title,
      String? message,
      String? cencelText,
      String? confirmText,
      bool? infoButton,
      String? infoText,
      required VoidCallback cancelTap,
      required VoidCallback confirmTap}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        var mq = MediaQuery.of(context).size;
        return AlertDialog(
          backgroundColor: AppColors.chatBlueGrey, 
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(mq.width * .035),
          ),
          // title:
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: mq.width * .15,
                alignment: Alignment.center,
                height: mq.width * .15,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(mq.width * .1)),
                child: SvgPicture.asset(
                  imageIcon,
                  fit: BoxFit.cover,
                  height: mq.width * .15,
                  width: mq.width * .15,
                ),
              ),
              SizedBox(height: mq.height * .02),
              MySFText(
                text: title,
                color: AppColors.white,
                fontSize: AppSizer.fontSize24,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
              SizedBox(height: mq.height * .01),
              MySFText(
                text: message ??
                    "Your current plan doesn't include this feature. Upgrade to a higher plan to explore all premium options and make the most out of your membership.",
                maxLines: 4,
                color: AppColors.white,
                fontSize: AppSizer.fontSize12,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ReusableButton(
                    text: cencelText ?? 'Not Now',
                    onTap: cancelTap,
                    backgroundColor: AppColors.white,
                    textColor: AppColors.pink,
                    width: mq.width * .35,
                    height: mq.width * .1,
                    borderSide: BorderSide(color: AppColors.pink),
                  ),
                ),
                SizedBox(width: mq.width * .01),
                Expanded(
                  child: ReusableButton(
                    text: confirmText ?? 'Upgrade',
                    onTap: confirmTap,
                    backgroundColor: AppColors.pink,
                    textColor: AppColors.white,
                    width: mq.width * .35,
                    height: mq.width * .1,
                  ),
                )
              ],
            )
          ],
        );
      },
    );
  }

// Congratulations Dialogue
  static void congratulationsDialogue(
    BuildContext context, {
    required String imageIcon,
    required String title,
    String? message,
    String? buttonText,
    int? messageMaxLines,
    required VoidCallback cancelTap,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        var mq = MediaQuery.of(context).size;
        return AlertDialog(
          backgroundColor: AppColors.chatBlueGrey,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(mq.width * .035),
          ),
          // title:
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: mq.width * .15,
                alignment: Alignment.center,
                height: mq.width * .15,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(mq.width * .1)),
                child: SvgPicture.asset(
                  imageIcon,
                  fit: BoxFit.cover,
                  height: mq.width * .15,
                  width: mq.width * .15,
                ),
              ),
              SizedBox(height: mq.height * .02),
              MySFText(
                text: title,
                color: AppColors.white,
                fontSize: AppSizer.fontSize24,
                maxLines: 1,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: mq.height * .01),
              MySFText(
                text: message ??
                    "Your current plan doesn't include this feature. Upgrade to a higher plan to explore all premium options and make the most out of your membership.",
                maxLines: messageMaxLines ?? 4,
                color: AppColors.white,
                fontSize: AppSizer.fontSize14,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ReusableButton(
              text: buttonText ?? 'Welcome',
              onTap: cancelTap,
              backgroundColor: AppColors.white,
              textColor: AppColors.pink,
              width: mq.width * .5,
              height: mq.width * .1,
              borderSide: BorderSide(color: AppColors.pink),
            ),
          ],
        );
      },
    );
  }
}


