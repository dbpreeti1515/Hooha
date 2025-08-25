import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;
  final String time;
  final String? senderName;
  final String? profileImage;

  const ChatBubble({
    required this.message,
    required this.isSender,
    required this.time,
    this.senderName,
    this.profileImage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: height * 0.01),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Padding(
            //   padding: EdgeInsets.only(right: width * 0.04),
            //   child: MySFText(
            //     text: 'You',
            //     fontSize: width * 0.035,
            //     fontWeight: FontWeight.w500,
            //     color: AppColors.white,
            //   ),
            // ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                margin: EdgeInsets.symmetric(horizontal: width * 0.04),
                constraints: BoxConstraints(maxWidth: width * 0.75),
                decoration: BoxDecoration(
                  color: AppColors.chatPink,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(width * 0.03),
                      bottomLeft: Radius.circular(width * 0.03),
                      bottomRight: Radius.circular(width * 0.005),
                      topRight: Radius.circular(width * 0.03)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    MySFText(
                      text: message,
                      fontSize: width * 0.037,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      maxLines: 100,
                    ),
                    SizedBox(height: width * .01),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        MySFText(
                          text: time,
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ),
                        SvgPicture.asset(
                          AppSvg.markAll,
                          width: width * 0.04,
                          height: width * 0.04,
                          fit: BoxFit.scaleDown,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.04,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CircleAvatar(
            //   backgroundColor: Colors.transparent,
            //   child: profileImage != null
            //       ? ClipOval(
            //           child: Image.asset(profileImage!, fit: BoxFit.cover),
            //         )
            //       : SvgPicture.asset(
            //           AppImages.dummyProfile,
            //           width: width * 0.1,
            //           height: width * 0.1,
            //         ),
            // ),
            SizedBox(width: width * 0.02),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // MySFText(
                  //   text: senderName ?? 'Unknown',
                  //   fontSize: width * 0.035,
                  //   fontWeight: FontWeight.w500,
                  //   color: AppColors.white,
                  // ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.01,
                    ),
                    margin: EdgeInsets.only(top: height * 0.005),
                    constraints: BoxConstraints(maxWidth: width * 0.75),
                    decoration: BoxDecoration(
                      color: AppColors.chatBlueGrey,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(width * 0.03),
                        bottomRight: Radius.circular(width * 0.03),
                        topRight: Radius.circular(width * 0.03),
                        topLeft: Radius.circular(width * 0.005),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        MySFText(
                          text: message,
                          fontSize: width * 0.037,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                          maxLines: 100,
                        ),
                        SizedBox(height: width * .02),
                        MySFText(
                          text: time,
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }
}
