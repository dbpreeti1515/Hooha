import 'package:flutter/material.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

void showVerrifDialogue(BuildContext context,
    {required VoidCallback confirmTap}) {
  showDialog(
    context: context,
     barrierDismissible: false,
    builder: (BuildContext contextt) {
      var mq = MediaQuery.of(contextt).size;
      return PopScope(
        canPop: false,
        child: AlertDialog(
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
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(mq.width * .1)),
                child: Icon(
                  Icons.warning,
                  color: AppColors.white,
                  size: mq.width * .1,
                ),
              ),
              SizedBox(height: mq.height * .02),
              MySFText(
                text: "Identity Verification Required!",
                color: AppColors.white,
                fontSize: AppSizer.fontSize24,
                fontWeight: FontWeight.w600,
                textAlign:  TextAlign.center,
              ),
              SizedBox(height: mq.height * .01),
              MySFText(
                text: "To continue, you must verify your identity. Please complete the verification process.",
                maxLines: 2,
                color: AppColors.white,
                fontSize: AppSizer.fontSize12,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
              ),
          
            ],
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            ReusableButton(
              text: 'Okay',
              onTap: confirmTap,
              backgroundColor: AppColors.white,
              textColor: AppColors.error,
              width: mq.width * .8,
              height: mq.width * .13,
              borderSide: BorderSide(color: AppColors.error),
            ),
          ],
        ),
      );
    },
  );
}
