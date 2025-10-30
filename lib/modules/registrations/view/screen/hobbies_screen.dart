import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_list.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/subscription_manage_utils.dart';
import '../../../../utils/components/AppBar/common_app_bar.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/reg_controller.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_wrap_clips.dart';

class HobbiesScreen extends StatelessWidget {
  final RegController controller = Get.find();
  final AppStatusController appStatusController = Get.find();

  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  HobbiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;
    return Scaffold(
        backgroundColor: AppColors.background,
        appBar: CommonAppBar(title: " ", showBack: true),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    MyMarkoOneText(
                      text: "Flex Your Faves",
                      fontSize: AppSizer.fontSize22,
                      color: AppColors.white,
                    ),
                    SizedBox(width: AppSizer.horizontal10),
                    SvgPicture.asset(AppSvg.ic_video_games)
                  ],
                ),
                SizedBox(height: AppSizer.vertical5),
                MySFText(
                  text: appStatus ==
                          true
                      ? "Pick your top hobbies \n (Required for app functionality) "
                      : "Pick your top hobbies – we’ll match the vibe! \n (You can add up to ${SubscriptionManageUtils.getMaxHobbies(currentUserController.userModel.value?.data?.planName)} hobbies in ${currentUserController.userModel.value?.data?.planName} Plan)",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical10),
                hobbiesTitle(
                    icon: AppImages.ic_adventures, text: "Adventure & Sports"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(
                  context,
                  items: AppList.hobbies,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical20),
                hobbiesTitle(
                    icon: AppImages.ic_creatives,
                    text: "Creative arts & Performance"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(
                  context,
                  items: AppList.learningAndIntellectualActivities,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical20),
                hobbiesTitle(
                    icon: AppImages.ic_social_culture,
                    text: "Social & Cultural Activities"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(
                  context,
                  items: AppList.socialAndCulturalActivities,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical30),
                hobbiesTitle(
                    icon: AppImages.ic_learning_intelluctual,
                    text: "Learning & Intellectual Activities"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(
                  context,
                  items: AppList.craftHealthAndWellness,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical30),
              ],
            ),
          ),
        ),
        floatingActionButton: CustomFloatingActionButton(
            context: context,
            onPressed: () async {
              // final planName =
              //     currentUserController.userModel.value?.data?.planName;
              // final maxAllowed =
              //     SubscriptionManageUtils.getMaxHobbies(planName);

              if (controller.selectedHobbies.isEmpty) {
                Fluttertoast.showToast(msg: "Select at least one hobby");
              }
              // else if (appStatusController.appStatus.value?.data?.appStatus ==
              //     true) {
              //   await controller.submitProfile(context);
              // }
              //  else if (maxAllowed != null &&
              //     controller.selectedHobbies.length > maxAllowed) {
              //   maxPhotoBottomSheet(
              //     context,
              //     selectedCount: controller.selectedHobbies.length.toString(),
              //     count: maxAllowed,
              //     type: 'Hobbies',
              //     reason: "But you're more than just $maxAllowed vibes.",
              //     message: "to unlock more & find your true tribe.",
              //     onTap: () {
              //       context.pop();
              //       context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
              //         "origin": "hobbies",
              //       });
              //     },
              //   );
              // }
              else {
                // ✅ WAIT for submitProfile to finish
                await controller.submitProfile(context);
                log("************************** isProfileCreated.value ${controller.isProfileCreated.value}");
                // ✅ Now check after navigation
                if (controller.isProfileCreated.value == true &&
                    currentUserController.userModel.value?.data?.isFreePlusPlan ==
                        true && currentUserController.userModel.value?.data?.planName == "Plus") {
                  log("************************** isProfileCreated.value ${controller.isProfileCreated.value}");

                  Future.delayed(const Duration(milliseconds: 500), () {
                    log("************************** isProfileCreated.value ${controller.isProfileCreated.value}");

                    AlertMessege.congratulationsDialogue(
                      context,
                      imageIcon: AppImages.membershipIcon,
                      title: "🎉 Congratulations! 🎉",
                      message:
                          "You’ve unlocked a FREE Plus Subscription, valid until 31st October.",
                      cancelTap: () {
                        Navigator.of(context, rootNavigator: true).pop();
                      },
                    );
                  });
                }
              }
            }));
  }
}

Widget hobbiesTitle({
  required String icon,
  required String text,
}) {
  return Row(
    children: [
      Image.asset(
        icon,
        width: AppSizer.width * 0.06,
        height: AppSizer.height * 0.06,
      ),
      SizedBox(width: AppSizer.horizontal10),
      MySFText(
        text: text,
        fontSize: AppSizer.fontSize16,
        color: AppColors.white,
        fontWeight: FontWeight.w500,
      ),
    ],
  );
}
