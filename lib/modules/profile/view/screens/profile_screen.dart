import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/models/message_response.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/view/widgets/preference_card.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/stripe/repository/stripe_repository.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/utils.dart';
import 'package:lottie/lottie.dart';
import '../../../../forDeployment/app_controller/app_status_controller.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/customTexts/my_sf_text.dart';
import '../../../inapp_purchase/controller/in_app_purchase_controller.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Prefer Get.find if controller is already put at app start.
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  final AppStatusController appStatusController = Get.find();

  // final StripeController stripeController = Get.put(StripeController());
  late InAppPurchaseController inAppPurchaseController;

  ///  ------ Need to be change the gift icons -------

  @override
  void initState() {
    super.initState();
    inAppPurchaseController = InAppPurchaseController(context);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final appStatus = appStatusController.appStatus.value?.data?.appStatus;
    return Obx(() {
      final user = currentUserController.userModel.value;

      if (currentUserController.isLoading.value) {
        return Center(
            child: Lottie.asset("assets/lottie/wave_loader.json", height: height * 0.1,));
      }

      if (user == null || user.data == null) {
        return const Center(
          child:
              Text("No user data found", style: TextStyle(color: Colors.white)),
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
                  ClipOval(
                    child: CacheImage(
                      image: user.data!.profilePicture ?? '',
                      width: width * 0.28,
                      height: width * 0.28,
                      fit: BoxFit.cover,
                      emptyImage: AppImages.dummyProfile,
                      emptyWidget: Image.asset(AppImages.dummyProfile),
                    ),
                  ),
                  // appStatus == true
                  //     ? SizedBox.shrink()
                  //     :
                  Positioned(
                    bottom: 2,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.015, vertical: width * 0.005),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: AppColors.white,
                      ),
                      child: MembershipUtils.getMembershipIcon(
                          user.data?.planName?.toString() ?? ''),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: width * 0.010),

            // Name (no inner Obx)
            MySFText(
              text: user.data?.name ?? 'User',
              fontWeight: FontWeight.w600,
              fontSize: width * 0.05,
              color: Colors.white,
            ),

            SizedBox(height: height * 0.015),

            // Info Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                user.data?.dob != "03-20-1847"
                    ? SvgPicture.asset(AppImages.balloonIcon)
                    : SizedBox.shrink(),
                SizedBox(width: width * 0.015),
                MySFText(
                  text: user.data?.dob != "03-20-1847"
                      ? user.data?.dob ?? "No DOB"
                      : "",
                  color: AppColors.white,
                  fontSize: AppSizer.fontSize14,
                ),
                SizedBox(width: width * 0.06),
                SvgPicture.asset(
                  user.data?.gender?.contains('Male') ?? false
                      ? AppImages.maleIcon
                      : AppImages.femaleIcon,
                  width: width * 0.04,
                ),
                SizedBox(width: width * 0.015),
                MySFText(
                  text: user.data?.gender ?? "No Gender",
                  color: AppColors.white,
                  fontSize: AppSizer.fontSize14,
                ),
                SizedBox(width: width * 0.06),
                appStatus == true
                    ? SizedBox.shrink()
                    : Utils.getZodiacIcon(user.data?.zodiacSign ?? "No Sign"),
                SizedBox(width: width * 0.015),
                appStatus == true
                    ? SizedBox.shrink()
                    : MySFText(
                        text: user.data?.zodiacSign ?? "No Sign",
                        color: AppColors.white,
                        fontSize: AppSizer.fontSize14,
                      ),
              ],
            ),

            SizedBox(height: width * 0.015),

            // Bio (no inner Obx)
            MySFText(
              text: user.data?.bio ?? '',
              textAlign: TextAlign.center,
              fontSize: AppSizer.fontSize14,
              fontWeight: FontWeight.w400,
              color: AppColors.white,
              maxLines: 3,
            ),

            SizedBox(height: height * 0.02),

            // Edit Profile Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ReusableButton(
                    onTap: () {
                      context.push(AppRoutes.PROFILE_DETAILS_SCREEN);
                    },
                    text: 'Edit Profile',
                    height: height * 0.05,
                    width: width * 0.35,
                    imageUrl: Image.asset(AppImages.ic_edit_w_bar),
                    backgroundColor: AppColors.greyButton,
                    textColor: AppColors.white),

// boost profile button

                user.data?.boostType == true
                    ? ReusableButton(
                        onTap: () {
                          final endDate =
                              formatBoostDate(user.data?.boostEndDate ?? '');
                          AlertMessege.congratulationsDialogue(
                            context,
                            imageIcon: AppImages.membershipIcon,
                            title: "Profile Boost Active",
                            messageMaxLines: 5,
                            message:
                                "Your profile is currently boosted and is being shown to more users at the top of the list. "
                                "Your boost will remain active until **$endDate**.",
                            cancelTap: () {
                              context.pop();
                            },
                            buttonText: "OK",
                          );
                        },
                        text: 'Profile Boosted',
                        height: height * 0.05,
                        width: width * 0.4,
                        imageUrl: SvgPicture.asset(
                          AppSvg.aiBot,
                          width: width * 0.05,
                        ),
                        backgroundColor: AppColors.white,
                        textColor: AppColors.black,
                      )
                    :
                    // for not boosted profile
                    ReusableButton(
                        onTap: user.data?.planName == 'Basic' ||
                                user.data?.planName == 'Plus'
                            ? () {
                                Fluttertoast.showToast(
                                    msg:
                                        "You can't boost your profile if you are on the Basic or Plus plan!");
                              }
                            : () {
                                AlertMessege.showAlert(
                                  context,
                                  imageIcon: AppImages.membershipIcon,
                                  title: "Boost Profile",
                                  cancelTap: () {
                                    context.pop();
                                  },
                                  confirmTap: () {
                                    // stripeController.boostProfile(context, 10);

                                    final productId = Platform.isIOS
                                        ? inAppPurchaseController
                                            .getiOSGiftProductId("boost")
                                        : inAppPurchaseController
                                            .getGiftProductId("boost");
                                    context.pop();
                                    inAppPurchaseController
                                        .handleOneTimePurchase(
                                      productId: productId,
                                      amount: 10.0,
                                      planId: "",
                                      paymentType: "boost",
                                      currency: "SGD",
                                    );
                                  },
                                  message:
                                      "Boost your profile at SG \$10, this will show your profiles to other at the top.",
                                );
                              },
                        text: 'Boost Profile',
                        height: height * 0.05,
                        width: width * 0.4,
                        imageUrl: SvgPicture.asset(
                          AppSvg.aiBot,
                          width: width * 0.05,
                        ),
                        backgroundColor: AppColors
                            .white, // backgroundColor: appStatusController.isFriendFinder.value ? AppColors.greyButton : AppColors.white,
                        textColor: AppColors
                            .black), //  textColor:appStatusController.isFriendFinder.value? AppColors.white : AppColors.black),
              ],
            ),

            SizedBox(height: width * .05),

            // Preferences Row
            appStatus == true
                ? SizedBox.shrink()
                : Row(
                    mainAxisAlignment:
                        //  appStatus == true
                        //     ? MainAxisAlignment.center
                        //     :
                        MainAxisAlignment.spaceBetween,
                    children: [
                      // appStatus == true
                      //     ? SizedBox.shrink()
                      //     :
                      PreferenceCard(
                          imageUrl: AppSvg.basic,
                          title: user.data?.planName ?? ''),
                      // appStatus == true
                      //     ? SizedBox.shrink()
                      //     : SizedBox(width: width * 0.01),
                      PreferenceCard(
                          imageUrl: AppImages.friendUnselectedIcon,
                          title:
                              '${user.data?.likedProfilesCount ?? 0} ${appStatus == true ? 'Accepted' : 'Likes'}'),
                      // appStatus == true
                      //     ? SizedBox(width: width * 0.05)
                      //     :
                      //      SizedBox.shrink(),
                      PreferenceCard(title: user.data?.zodiacSign ?? ''),
                    ],
                  ),

            SizedBox(height: width * .05),

            // Hobbies
            if ((user.data?.hobbies ?? []).isNotEmpty)
              Align(
                alignment: Alignment.topLeft,
                child: Wrap(
                  spacing: width * .015,
                  runSpacing: width * .025,
                  children: user.data!.hobbies!
                      .map((hobby) => HobbiesContainer(text: hobby))
                      .toList(),
                ),
              ),

            SizedBox(height: width * .05),

            // Images
            if ((user.data?.images ?? []).isNotEmpty)
              Align(
                alignment: Alignment.topLeft,
                child: Wrap(
                  spacing: width * .025,
                  runSpacing: width * .025,
                  children: user.data!.images!
                      .map(
                        (img) => ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            img,
                            width: width * .21,
                            height: width * .21,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: width * .21,
                                height: width * .21,
                                color: Colors.grey[300],
                                child: Icon(Icons.broken_image,
                                    size: width * 0.08, color: Colors.grey),
                              );
                            },
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
          ],
        ),
      );
    });
  }
}


