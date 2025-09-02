import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

void showDeleteAccountDialog(BuildContext context,
    {required VoidCallback confirmTap}) {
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
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(mq.width * .1)),
              child: Icon(
                Icons.delete,
                color: AppColors.white,
                size: mq.width * .1,
              ),
            ),
            SizedBox(height: mq.height * .02),
            MySFText(
              text: "Delete Account!",
              color: AppColors.white,
              fontSize: AppSizer.fontSize24,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: mq.height * .01),
            MySFText(
              text: "Are you sure you want to delete your profile? ",
              maxLines: 1,
              color: AppColors.white,
              fontSize: AppSizer.fontSize12,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
            ),
            MySFText(
              text:
                  "This action is irreversible and will permanently remove all your data from our platform.",
              maxLines: 3,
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
                  text: 'No',
                  onTap: () {
                    context.pop();
                  },
                  backgroundColor: AppColors.white,
                  textColor: AppColors.error,
                  width: mq.width * .35,
                  height: mq.width * .1,
                  borderSide: BorderSide(color: AppColors.error),
                ),
              ),
              SizedBox(width: mq.width * .01),
              Expanded(
                child: ReusableButton(
                  text: 'Confirm',
                  onTap: confirmTap,
                  backgroundColor: AppColors.error,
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
