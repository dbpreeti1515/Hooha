import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/modules/profile/view/widgets/custom_update_hobies_clip.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_list.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/subscription_manage_utils.dart';

class HobbiesUpdateScreen extends StatelessWidget {
  final UpdateProfileController controller = Get.put(UpdateProfileController());
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();

  HobbiesUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Reset selectedHobbies to show only saved hobbies from API
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.resetToSavedHobbies();
    });
    var width = MediaQuery.of(context).size.width;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          // Reset to saved hobbies when leaving the screen
          controller.resetToSavedHobbies();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: CustomAppBar(
          title: "",
          context: context,
          isBackIcon: true,
          onBackPress: () {
            controller.resetToSavedHobbies();
            context.pop();
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MySFText(
                      text: "Hobbies",
                      fontSize: AppSizer.fontSize22,
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    MySFText(
                      text: "3 of 3",
                      fontSize: AppSizer.fontSize12,
                      color: AppColors.white,
                    ),
                  ],
                ),
                SizedBox(height: AppSizer.vertical5),
                MySFText(
                  text:
                      "Add up to 3 Hobbies to your Profile to help you find people who share what you love",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical5),
                hobbiesTitle(
                    icon: AppImages.ic_adventures, text: "Adventure & Sports"),
                SizedBox(height: AppSizer.vertical10),
                customWrapClipHobbies(
                context,
                  items: AppList.hobbies,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical10),
                hobbiesTitle(
                    icon: AppImages.ic_creatives,
                    text: "Creative arts & Performance"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(
                  context,
                  items: AppList.competitiveGamesMusicPerformingArts,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical10),
                hobbiesTitle(
                    icon: AppImages.ic_learning_intelluctual,
                    text: "Learning & Intellectual Activities"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(
                  context,
                  items: AppList
                      .learningAndIntellectualActivities, // Learning & Intellectual section
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical10),
                hobbiesTitle(
                    icon: AppImages.ic_social_culture,
                    text: "Social & Cultural Activities"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(  
                  context,
                  items: AppList
                      .socialAndCulturalActivities, // Learning & Intellectual section
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical10),
                hobbiesTitle(
                    icon: AppImages.ic_adventures,
                    text: "Craft, Health &  Wellness"),
                SizedBox(height: AppSizer.vertical5),
                customWrapClipHobbies(  
                  context,
                  items: AppList
                      .craftHealthAndWellness, // Learning & Intellectual section
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical30),
                CustomElevatedButton(
                    text: "Save",
                    onPressed: () {
                      print(
                          '*********************************************${controller.selectedHobbies}');
                      final planName =
                          currentUserController.userModel.value?.data?.planName;
                      final maxAllowed =
                          SubscriptionManageUtils.getMaxHobbies(planName);

                      if (controller.selectedHobbies.isEmpty) {
                        Fluttertoast.showToast(
                            msg: "Select at least one hobby");
                      } else if (maxAllowed != null &&
                          controller.selectedHobbies.length > maxAllowed) {
                        AlertMessege.showAlert(
                          context,
                          imageIcon: AppImages.membershipIcon,
                          title: "$planName Plan",
                          cancelTap: () {
                            context.pop();
                          },
                          confirmTap: () {
                            context.push(AppRoutes.SUBSCRIPTION_SCREEN);
                            context.pop();
                          },
                        );
                      } else {
                        controller.updateUserHobbies(context);
                      }
                    }),
                SizedBox(height: AppSizer.vertical40)
              ],
            ),
          ),
        ),
      ),
    );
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
