import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/view/widgets/preference_card.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/customTexts/my_sf_text.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final user = currentUserController.userModel.value;

    return Obx(() {
      if (currentUserController.isLoading.value) {
        /// Loader while fetching API
        return const Center(
          child: CircularProgressIndicator(color: AppColors.white),
        );
      }

      if (user == null) {
        return const Center(
          child: Text(
            "No user data found",
            style: TextStyle(color: Colors.white),
          ),
        );
      }

      return SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.035),
        child: Column(
          children: [
            SizedBox(
              height: height * 0.15,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: width * 0.14,
                    backgroundImage: (user.data?.profilePicture != null &&
                            user.data!.profilePicture!.isNotEmpty)
                        ? NetworkImage(user.data!.profilePicture!)
                        : AssetImage(AppImages.dummyProfile),
                  ),
                  Positioned(
                    bottom: 2,
                    child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.015, vertical: width * 0.005),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: AppColors.white,
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppSvg.basic,
                              fit: BoxFit.scaleDown,
                              width: width * .037,
                              height: width * .06,
                            ),
                            SizedBox(
                              width: width * .01,
                            ),
                            MySFText(
                                text: user.data?.planName?.toString() ?? ''),
                          ],
                        )),
                  ),
                ],
              ),
            ),

            SizedBox(height: width * 0.01),

            /// Name
            Obx(() {
              final user = currentUserController.userModel.value;
              return MySFText(
                text: user?.data?.name ?? 'User',
                fontWeight: FontWeight.w600,
                fontSize: width * 0.05,
                color: Colors.white,
              );
            }),

            SizedBox(height: height * 0.015),

            /// Info Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppImages.balloonIcon),
                SizedBox(width: width * 0.015),
                MySFText(
                  text: user.data?.dob ?? "No DOB",
                  color: AppColors.white,
                  fontSize: AppSizer.fontSize14,
                ),
                SizedBox(width: width * 0.06),
                SvgPicture.asset(AppImages.maleIcon),
                SizedBox(width: width * 0.015),
                MySFText(
                  text: user.data?.gender ?? "No Gender",
                  color: AppColors.white,
                  fontSize: AppSizer.fontSize14,
                ),
                SizedBox(width: width * 0.06),
                SvgPicture.asset(AppImages.signAries),
                SizedBox(width: width * 0.015),
                MySFText(
                  text: user.data?.zodiacSign ?? "No Sign",
                  color: AppColors.white,
                  fontSize: AppSizer.fontSize14,
                ),
              ],
            ),

            SizedBox(height: width * 0.035),

            /// Bio
            Obx(() {
              final user = currentUserController.userModel.value;

              return MySFText(
                text: user?.data?.bio ?? '',
                textAlign: TextAlign.center,
                fontSize: AppSizer.fontSize14,
                fontWeight: FontWeight.w400,
                color: AppColors.white,
              );
            }),

            SizedBox(height: height * 0.03),

            /// Edit Profile Button
            Center(
              child: SizedBox(
                width: width * 0.4,
                height: height * 0.05,
                child: ElevatedButton(
                  onPressed: () {
                    context.push(AppRoutes.PROFILE_DETAILS_SCREEN);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF858196),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppImages.ic_edit_w_bar),
                      SizedBox(width: width * 0.02),
                      MySFText(
                        text: 'Edit Profile',
                        color: AppColors.white,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: width * .05),

            /// Preferences Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PreferenceCard(
                  imageUrl: AppSvg.basic,
                  title: user.data?.planName ?? '',
                ),
                PreferenceCard(
                  imageUrl: AppSvg.likes,
                  title: '${user.data?.likedProfilesCount} Likes',
                ),
                PreferenceCard(
                  imageUrl: AppSvg.zodiac,
                  title: user.data?.zodiacSign ?? '',
                )
              ],
            ),
            SizedBox(height: width * .05),

            if (user.data?.hobbies != null && user.data!.hobbies!.isNotEmpty)
              Wrap(
                spacing: width * .015,
                runSpacing: width * .025,
                children: user.data!.hobbies!
                    .map((hobby) => HobbiesContainer(text: hobby))
                    .toList(),
              ),

            SizedBox(height: width * .05),

            /// Images
            if (user.data?.images != null && user.data!.images!.isNotEmpty)
              Wrap(
                spacing: width * .05,
                runSpacing: width * .025,
                children: user.data!.images!
                    .map((img) => ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            img,
                            width: width * .25,
                            height: width * .25,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: width * .25,
                                height: width * .25,
                                color: Colors.grey[300],
                                child: Image.asset(
                                  AppImages.dummyProfile,
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          ),
                        ))
                    .toList(),
              ),
          ],
        ),
      );
    });
  }
}
