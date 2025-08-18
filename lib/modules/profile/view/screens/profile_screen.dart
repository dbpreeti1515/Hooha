// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooha/modules/home/controller/current_user_controller.dart';
// import 'package:hooha/modules/profile/view/widgets/preference_card.dart';
// import 'package:hooha/routes/app_pages.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/constants/app_sizer.dart';
// import 'package:hooha/utils/constants/app_svg.dart';
// import '../../../../utils/constants/app_images.dart';
// import '../../../../utils/customTexts/my_sf_text.dart';

// class ProfileScreen extends StatelessWidget {
//   ProfileScreen({super.key});

//   final CurrentUserController currentUserController =
//       Get.put(CurrentUserController());

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;

//     var user = currentUserController.userModel.value;

//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: width * 0.035),
//       child: Center(
//         child: Column(
//           children: [
//             /// Avatar + Plan Badge
//             SizedBox(
//               height: height * 0.15,
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   CircleAvatar(
//                     radius: width * 0.14,
//                     backgroundImage: AssetImage(AppImages.dummyProfile),
//                     // backgroundImage: NetworkImage(user?.profilePicture ?? "https://img.freepik.com/free-vector/isolated-young-handsome-man-different-poses-white-background-illustration_632498-859.jpg"),
//                   ),
//                   Positioned(
//                     bottom: 2,
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(4),
//                         color: AppColors.white,
//                       ),
//                       child: SvgPicture.asset(
//                         AppImages.basicPlanIcon,
//                         height: height * 0.03,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: width * 0.01),

//             /// Name
//             MySFText(
//               text: user?.data?.name ?? 'User',
//               fontWeight: FontWeight.w600,
//               fontSize: width * 0.05,
//               color: Colors.white,
//             ),

//             SizedBox(height: height * 0.015),

//             /// Info Row
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 SvgPicture.asset(AppImages.balloonIcon),
//                 SizedBox(width: width * 0.015),
//                 MySFText(
//                   text: user?.data?.dob ?? "no data",
//                   color: AppColors.white,
//                   fontSize: AppSizer.fontSize14,
//                 ),
//                 SizedBox(width: width * 0.06),
//                 SvgPicture.asset(AppImages.maleIcon),
//                 SizedBox(width: width * 0.015),
//                 MySFText(
//                   text: user?.data?.dob ?? 'No Data',
//                   color: AppColors.white,
//                   fontSize: AppSizer.fontSize14,
//                 ),
//                 SizedBox(width: width * 0.06),
//                 SvgPicture.asset(AppImages.signAries),
//                 SizedBox(width: width * 0.015),
//                 MySFText(
//                   text: user?.data?.zodiacSign ?? "no data",
//                   color: AppColors.white,
//                   fontSize: AppSizer.fontSize14,
//                 ),
//               ],
//             ),

//             SizedBox(height: width * 0.035),

//             /// Bio
//             MySFText(
//               text: user?.data?.bio ??
//                   'Adventure-Seeker, Foodie, & Gym-Goer. Love nature hikes, DIY projects & good conversations. Let’s chat!',
//               textAlign: TextAlign.center,
//               fontSize: AppSizer.fontSize14,
//               fontWeight: FontWeight.w400,
//               color: AppColors.white,
//             ),

//             SizedBox(height: height * 0.03),

//             Center(
//               child: SizedBox(
//                 width: width * 0.4,
//                 height: height * 0.05,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     context.push(AppRoutes.PROFILE_DETAILS_SCREEN);
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xFF858196),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(24),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Image.asset(AppImages.ic_edit_w_bar),
//                       SizedBox(width: width * 0.02),
//                       MySFText(
//                         text: 'Edit Profile',
//                         color: AppColors.white,
//                         fontSize: width * 0.04,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(
//               height: width * .05,
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 PreferenceCard(
//                   imageUrl: AppSvg.basic,
//                   title: 'Basic',
//                 ),
//                 PreferenceCard(
//                   imageUrl: AppSvg.likes,
//                   title: '3 Like',
//                 ),
//                 PreferenceCard(
//                   imageUrl: AppSvg.zodiac,
//                   title: 'Zodiac',
//                 )
//               ],
//             ),
//             SizedBox(
//               height: width * .05,
//             ),
//             Row(
//               spacing: width * .015,
//               children: [
//                 HobbiesContainer(
//                   text: 'Travel',
//                 ),
//                 HobbiesContainer(
//                   text: 'Excercise',
//                 ),
//                 HobbiesContainer(
//                   text: 'Gym',
//                 )
//               ],
//             ),
//             SizedBox(
//               height: width * .05,
//             ),
//             Row(
//               spacing: width * .015,
//               children: [
//                 ImageContainer(
//                     imageUrl:
//                         'https://c0.wallpaperflare.com/preview/647/197/313/fashion-men-portraits-shopify.jpg'),
//                 ImageContainer(
//                     imageUrl:
//                         'https://c0.wallpaperflare.com/preview/647/197/313/fashion-men-portraits-shopify.jpg'),
//                 ImageContainer(
//                     imageUrl:
//                         'https://c0.wallpaperflare.com/preview/647/197/313/fashion-men-portraits-shopify.jpg')
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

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

    return Obx(() {
      if (currentUserController.isLoading.value) {
        /// Loader while fetching API
        return const Center(
          child: CircularProgressIndicator(color: Colors.white),
        );
      }

      final user = currentUserController.userModel.value;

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
            /// Avatar + Plan Badge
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
                        : const AssetImage(AppImages.dummyProfile)
                            as ImageProvider,
                  ),
                  Positioned(
                    bottom: 2,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: AppColors.white,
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

            SizedBox(height: width * 0.01),

            /// Name
            MySFText(
              text: user.data?.name ?? 'User',
              fontWeight: FontWeight.w600,
              fontSize: width * 0.05,
              color: Colors.white,
            ),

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
            MySFText(
              text: user.data?.bio ??
                  'Adventure-Seeker, Foodie, & Gym-Goer. Love nature hikes, DIY projects & good conversations. Let’s chat!',
              textAlign: TextAlign.center,
              fontSize: AppSizer.fontSize14,
              fontWeight: FontWeight.w400,
              color: AppColors.white,
            ),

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
                  title: 'Basic',
                ),
                PreferenceCard(
                  imageUrl: AppSvg.likes,
                  title: '3 Like',
                ),
                PreferenceCard(
                  imageUrl: AppSvg.zodiac,
                  title: 'Zodiac',
                )
              ],
            ),

            SizedBox(height: width * .05),

            if (user.data?.hobbies != null && user.data!.hobbies!.isNotEmpty)
              Wrap(
                spacing: width * .015,
                children: user.data!.hobbies!
                    .map((hobby) => HobbiesContainer(text: hobby))
                    .toList(),
              ),

            SizedBox(height: width * .05),

            /// Images
            if (user.data?.images != null && user.data!.images!.isNotEmpty)
              Wrap(
                spacing: width * .015,
                children: user.data!.images!
                    .map((img) => ImageContainer(imageUrl: img))
                    .toList(),
              ),
          ],
        ),
      );
    });
  }
}
