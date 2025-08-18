import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_sizer.dart';

import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/customTexts/my_sf_text.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final CurrentUserController currentUserController = Get.find();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    var user = currentUserController.userModel.value;

    return Center(
      child: Column(
        children: [
          /// Avatar + Plan Badge
          SizedBox(
            height: height * 0.15,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(
                  radius: width * 0.14,
                  backgroundImage: AssetImage(AppImages.dummyProfile),
                  // backgroundImage: NetworkImage(user?.profilePicture ?? "https://img.freepik.com/free-vector/isolated-young-handsome-man-different-poses-white-background-illustration_632498-859.jpg"),
                ),
                Positioned(
                  bottom: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                    ),
                    child: SvgPicture.asset(
                      AppImages.basicPlanIcon,
                      height: height * 0.03,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: height * 0.01),

          /// Name
          MySFText(
            text: user?.name ?? 'User',
            fontWeight: FontWeight.w600,
            fontSize: width * 0.05,
            color: Colors.white,
          ),

          SizedBox(height: height * 0.015),

          /// Info Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppImages.balloonIcon), //
              SizedBox(width: width * 0.015),
              MySFText(
                text: user?.dob ?? "no data",
                color: Colors.white,
                fontSize: width * 0.034,
              ),
              SizedBox(width: width * 0.04),
              SvgPicture.asset(AppImages.maleIcon),
              SizedBox(width: width * 0.015),
              MySFText(
                text: 'Male',
                color: Colors.white,
                fontSize: width * 0.034,
              ),
              SizedBox(width: width * 0.04),
              SvgPicture.asset(AppImages.signAries),
              SizedBox(width: width * 0.015),
              MySFText(
                text: user?.zodiacSign ?? "no data",
                color: Colors.white,
                fontSize: width * 0.034,
              ),
            ],
          ),

          SizedBox(height: height * 0.02),

          /// Bio
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
            child: MySFText(
              text: 'Adventure-Seeker, Foodie, & Gym-Goer. Love nature hikes, DIY projects & good conversations. Let’s chat!',
              textAlign: TextAlign.center,
              fontSize: AppSizer.fontSize14,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),

          SizedBox(height: height * 0.03),

          Center(
            child: SizedBox(
              width: width*0.4,
              height: height*0.05,
              child: ElevatedButton(
                onPressed: () {
                  context.push(AppRoutes.PROFILE_DETAILS_SCREEN);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF858196),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AppImages.ic_edit_w_bar
                    ),
                    SizedBox(width: width * 0.02),
                    MySFText(
                      text: 'Edit Profile',
                      color: Colors.white,
                      fontSize: width * 0.04,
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
