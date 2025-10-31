import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/modules/chat/widgets/bottomsheet.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/modules/home/widgets/common_selection_widget.dart';
import 'package:hooha/modules/registrations/controller/subscription_screen_controller.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:lottie/lottie.dart';
import '../../../forDeployment/app_controller/app_status_controller.dart';
import '../../../utils/common/custom_elevated_button.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../../liked_by/controller/liked_by_controller.dart';
import '../controller/user_detail_controller.dart';
import '../widgets/my_icon_button.dart';

class UserDetailScreen extends StatelessWidget {
  final String userId;
  final String origin;

  UserDetailScreen({super.key, required this.userId, required this.origin});
  final HomeController controller = Get.put(HomeController());
  final AppStatusController appStatusController = Get.find();
  final SubscriptionScreenController subscriptionScreenController = Get.find();
  final UserDetailController userDetailController =
      Get.put(UserDetailController());
  final ChatDetailController chatController = Get.put(ChatDetailController());
  final LikedByController likedByController = Get.put(LikedByController());

  @override
  Widget build(BuildContext context) {
    userDetailController.getUserDetails(userId);
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    var appStatus = appStatusController.appStatus.value?.data?.appStatus;

    return SafeArea(
      child: Scaffold(
        body: Obx(() {
          if (userDetailController.isLoading.value) {
            return Center(
              child: Lottie.asset(
                "assets/lottie/wave_loader.json",
                height: height * 0.1,
              ),
            );
          }
          final user = userDetailController.userModel.value?.data;

          if (user == null) {
            return const Center(
              child: Text('User not found'),
            );
          }
          return SizedBox(
            height: height,
            width: width,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                SizedBox(
                  width: width,
                  height: height * 0.7,
                  child: PageView.builder(
                    physics: const BouncingScrollPhysics(),
                    controller: controller.imageController,
                    itemCount: userDetailController
                            .userModel.value?.data?.images?.length ??
                        0,
                    onPageChanged: controller.updatePage,
                    itemBuilder: (_, index) {
                      return CacheImage(
                        image: userDetailController
                                .userModel.value?.data?.images?[index] ??
                            '',
                        fit: BoxFit.cover,
                        width: width,
                        height: height * 0.7,
                        emptyImage: AppImages.dummyProfile,
                        emptyWidget: Image.asset(AppImages.dummyProfile),
                      );
                    },
                  ),
                ),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: height * 0.02),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            // Back button
                            InkWell(
                              onTap: () => context.pop(),
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.black.withOpacity(0.4),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            userDetailController.userModel.value?.data?.images
                                            ?.length ==
                                        6 ||
                                    userDetailController.userModel.value?.data
                                            ?.images?.length ==
                                        7 ||
                                    userDetailController.userModel.value?.data
                                            ?.images?.length ==
                                        8 ||
                                    userDetailController.userModel.value?.data
                                            ?.images?.length ==
                                        9
                                ? SizedBox.shrink()
                                : SizedBox(width: width * 0.2),
                            Obx(
                              () => Row(
                                children: List.generate(
                                  userDetailController.userModel.value?.data
                                          ?.images?.length ??
                                      0,
                                  (index) => AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    height: 6,
                                    width:
                                        controller.currentIndex.value == index
                                            ? 40
                                            : 20,
                                    decoration: BoxDecoration(
                                      color:
                                          controller.currentIndex.value == index
                                              ? Colors.white
                                              : Colors.white24,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.28),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                controller.previousPage();
                              },
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.black.withOpacity(0.4),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                controller.nextPage();
                              },
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.black.withOpacity(0.4),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.18),
                      if (appStatus == true) ...[
                        if (origin.trim() == 'home') ...[
                          CustomElevatedButton(
                              text: "Send Request",
                              buttonHeight: width * 0.12,
                              buttonWidth: width - 40,
                              buttonColor: AppColors.primary,
                              textColor: AppColors.white,
                              borderColor: AppColors.primary,
                              onPressed: () {
                                likedByController.likeUser(context, userId);
                              })
                        ] else ...[
                          CustomElevatedButton(
                              text: "Accepted",
                              buttonHeight: width * 0.12,
                              buttonWidth: width - 40,
                              buttonColor: AppColors.primary,
                              textColor: AppColors.white,
                              borderColor: AppColors.primary,
                              onPressed: () {
                                likedByController.likeUser(context, userId);
                              })
                        ]
                      ] else ...[
                        if (origin.trim() == 'likedBy') ...[
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(width: width * 0.03),
                                MyIconButton(
                                  color: AppColors.white,
                                  width: width,
                                  iconImg: AppImages.dislikeIcon,
                                  onTap: () async {
                                    await likedByController.dislikeApi(
                                        context, userId);
                                  },
                                ),
                                SizedBox(width: width * 0.03),
                                MyIconButton(
                                  color: AppColors.white,
                                  width: width,
                                  iconImg: AppImages.likeIcon,
                                  onTap: () async {
                                    await likedByController.likeUser(
                                        context, userId);
                                  },
                                ),
                                SizedBox(width: width * 0.03),
                                // hasSuperLikePlan
                                //     ?
                                MyIconButton(
                                  width: width,
                                  iconImg: AppSvg.icSuperLike,
                                  onTap: () async {
                                    controller.isSuperLike.value = true;
                                    await likedByController.likeUser(
                                        context, userId);
                                  },
                                )
                                // : SizedBox.shrink()
                              ],
                            ),
                          ),
                        ],
                      ],
                      Container(
                        width: width,
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.05, vertical: height * 0.03),
                        decoration: BoxDecoration(
                            color: AppColors.background.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(width * 0.06)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MySFText(
                              text: userDetailController
                                      .userModel.value?.data?.name ??
                                  '',
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                              fontSize: width * 0.062,
                            ),
                            SizedBox(height: height * 0.01),
                            Wrap(
                              spacing: width * 0.03,
                              runSpacing: height * 0.01,
                              children: [
                                TileWidget(
                                    iconImg: AppImages.signAries,
                                    text: userDetailController.userModel.value
                                            ?.data?.zodiacSign ??
                                        ''),
                                TileWidget(
                                    iconImg: AppImages.balloonIcon,
                                    text: userDetailController
                                            .userModel.value?.data?.age
                                            .toString() ??
                                        ''),
                                TileWidget(
                                    iconImg: AppImages.femaleIcon,
                                    text: userDetailController
                                            .userModel
                                            .value
                                            ?.data
                                            ?.partnerPreferences
                                            ?.gender
                                            ?.first
                                            .toString() ??
                                        ''),
                                TileWidget(
                                    iconImg: AppImages.zodiacLogo, text: '25%'),
                                TileWidget(
                                    iconImg: AppImages.japanIcon,
                                    text: userDetailController
                                            .userModel.value?.data?.location ??
                                        ''),
                              ],
                            ),
                            SizedBox(height: height * 0.02),
                            MySFText(
                              text: 'Bio',
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                              color: AppColors.pink,
                            ),
                            // SizedBox(height: height * 0.01),
                            MySFText(
                              text: userDetailController
                                      .userModel.value?.data?.bio ??
                                  '',
                              color: AppColors.white,
                            ),

                            SizedBox(height: height * 0.01),

                            // Interests
                            MySFText(
                              text: 'Preferences',
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                              color: AppColors.pink,
                            ),
                            // SizedBox(height: height * 0.01),

                            MySFText(
                              text: (userDetailController.userModel.value?.data
                                          ?.partnerPreferences?.gender ??
                                      [])
                                  .join(', '),
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                              color: AppColors.white,
                            ),

                            SizedBox(height: height * 0.01),

                            MySFText(
                              text: 'Job',
                              color: AppColors.pink,
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                            ),
                            // SizedBox(height: height * 0.01),

                            MySFText(
                              text: userDetailController
                                      .userModel.value?.data?.job ??
                                  '',
                              color: AppColors.white,
                            ),

                            SizedBox(height: height * 0.01),

                            MySFText(
                              text: 'Common Hobbies',
                              color: AppColors.pink,
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: height * 0.01),
                            Wrap(
                              spacing: width * 0.025,
                              runSpacing: height * 0.01,
                              children: (userDetailController.userModel.value
                                          ?.data?.commonHobbies ??
                                      [])
                                  .map((hobby) =>
                                      CommonSelectWidget(text: hobby))
                                  .toList(),
                            ),

                            SizedBox(height: height * 0.01),
                            MySFText(
                              text: 'Hobbies',
                              color: AppColors.pink,
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: height * 0.01),
                            Wrap(
                              spacing: width * 0.025,
                              runSpacing: height * 0.01,
                              children: (userDetailController
                                          .userModel.value?.data?.hobbies ??
                                      [])
                                  .map((hobby) =>
                                      CommonSelectWidget(text: hobby))
                                  .toList(),
                            ),

                            SizedBox(
                              height: height * 0.1,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}
