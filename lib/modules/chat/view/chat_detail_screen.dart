import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooha/modules/chat/widgets/chat_bubble.dart';
import 'package:hooha/modules/chat/widgets/gift_bottomsheet.dart';
import 'package:hooha/utils/common/simple_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';

class ChatDetailScreen extends StatelessWidget {
  const ChatDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.chatBackground,
      resizeToAvoidBottomInset: true,
      appBar: SimpleAppbar(
        title: 'Cameron Williamson',
        videoTap: () {},
        callTap: () {},
        leadingIcon: Icon(
          Icons.arrow_back_ios,
          color: Colors.white,
          size: AppRes.width * 0.049,
        ),
        actionWidget1: SvgPicture.asset(AppSvg.videoCall,
            colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn)),
        actionWidget2: SvgPicture.asset(AppSvg.callIcon,
            colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn)),
        profileIcon: Image.asset(AppImages.dummyProfile),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            reverse: true,
            padding: EdgeInsets.only(top: height * 0.01),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ChatBubble(
                  message:
                      "Hi, I’ve booked a delivery for my furniture from my home to the office. Can you confirm when you’ll be arriving?",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                ChatBubble(
                  message:
                      "Hello! Sure! I’ve received your delivery request. I’ll be arriving at your location in about 30 minutes.",
                  isSender: false,
                  senderName: "Cameron Williamson",
                  profileImage: AppImages.dummyProfile,
                  time: "Friday 5:55pm",
                ),
                ChatBubble(
                  message:
                      "Great! Can you please ensure the items are packed carefully? One of them is fragile.",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                ChatBubble(
                  message:
                      "Of course, I will handle everything with care. I’ll check the fragile items and make sure they’re packed",
                  isSender: false,
                  senderName: "Cameron Williamson",
                  profileImage: AppImages.dummyProfile,
                  time: "Friday 5:55pm",
                ),
                ChatBubble(
                  message:
                      "Thank you! Also, the pickup address is 416 Maple St., and the drop-off is at 221 Oak St., right?",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                SizedBox(height: height * .1),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: Container(
                height: width * .24,
                decoration: BoxDecoration(
                  color: AppColors.whiteBlur.withAlpha((.3 * 255).round()),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.03),
                    topRight: Radius.circular(width * 0.03),
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(width * 0.09),
                          border: Border.all(
                            width: width * .0002,
                            color: AppColors.secondary,
                          ),
                        ),
                        child: TextField(
                          style: TextStyle(
                            fontSize: width * 0.035,
                            color: AppColors.secondary,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Start typing...',
                            border: InputBorder.none,
                            suffixIcon: SvgPicture.asset(
                              AppSvg.sendMessageIcon,
                              fit: BoxFit.scaleDown,
                            ),
                            suffixIconConstraints: BoxConstraints(
                              minHeight: width * 0.035,
                              minWidth: width * 0.035,
                            ),
                            hintStyle: TextStyle(
                              color: AppColors.secondary,
                              fontSize: width * 0.035,
                            ),
                          ),
                          cursorColor: AppColors.darkgrey,
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    GestureDetector(
                      onTap: () {
                        showGiftBottomSheet(context);
                      },
                      child: CircleAvatar(
                        backgroundColor: AppColors.background,
                        radius: width * 0.07,
                        child: SvgPicture.asset(
                          AppSvg.gift,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
