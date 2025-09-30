import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/common/my_text_field.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class Bottomsheet {
  static void showReportUser(BuildContext context,
      {required TextEditingController controller,
      required Function() proceedTap}) {
    var mq = MediaQuery.of(context).size;
    showModalBottomSheet(
      backgroundColor: AppColors.chatBackground,
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(mq.width * .07)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    vertical: mq.width * .025, horizontal: mq.width * .04),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: mq.width * .035),

                    /// Title
                    Row(
                      children: [
                        MySFText(
                          text: 'Report User',
                          fontSize: AppSizer.fontSize20,
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    SizedBox(height: mq.height * .02),

                    /// Reason Input
                    MyTextFiled(
                      title: 'Reason for Report',
                      controller: controller,
                      hintText: 'Type your reason here...',
                    ),
                    SizedBox(height: mq.height * .025),

                    /// Info text
                    MySFText(
                      text:
                          'Reports are confidential. Our team will review the information you provide and take appropriate action.',
                      fontSize: AppSizer.fontSize13,
                      color: AppColors.greyButton,
                      fontWeight: FontWeight.w400,
                      maxLines: 3,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: mq.height * .025),

                    /// Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: ReusableButton(
                            text: 'Cancel',
                            onTap: () {
                              context.pop();
                            },
                            backgroundColor: AppColors.white,
                            textColor: AppColors.pink,
                            borderRadius: mq.width * .035,
                            height: mq.width * .13,
                            borderSide:
                                BorderSide(width: 1, color: AppColors.pink),
                          ),
                        ),
                        SizedBox(width: mq.width * .02),
                        Expanded(
                          child: ReusableButton(
                            text: 'Submit Report',
                            onTap: proceedTap,
                            backgroundColor: AppColors.pink,
                            textColor: AppColors.white,
                            borderRadius: mq.width * .035,
                            height: mq.width * .13,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: mq.height * .02),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
