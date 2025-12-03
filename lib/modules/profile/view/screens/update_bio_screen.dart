import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/components/dialogue/alert_dialogue.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../registrations/view/widget/custom_unbounded_textfield.dart';

class UpdateBioScreen extends StatelessWidget {
  UpdateBioScreen({super.key});

  final UpdateProfileController controller = Get.put(UpdateProfileController());
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return PopScope(
      onPopInvokedWithResult: (didPop, result) =>
          Get.delete<UpdateProfileController>(),
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: CustomAppBar(
            title: "",
            context: context,
            isBackIcon: true,
            onBackPress: () {
              Get.delete<UpdateProfileController>();
              context.pop();
            },
          ),
          body: Padding(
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
                      text: "Bio",
                      fontSize: AppSizer.fontSize22,
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
                SizedBox(height: AppSizer.vertical5),
                MySFText(
                  text: "Add a Bio to Let Others Know You Better",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical10),
                customUnboundedTextField(
                  controller: controller.bioController,
                  hintText: "Marketing Specialist at a tech startup. I work on campaigns and love exploring new strategies to reach people.",
                  maxLines: 3, 
                  maxCharacters: 225,
                  maxLengthText: "Max : 250 characters",
                ),
                Obx(() {
                  return controller.isLoading.value
                      ? CircularProgressIndicator()
                      : ReusableButton(
                          onTap: currentUserController
                                      .userModel.value?.data?.planName ==
                                  'Basic'
                              ? () {
                                  AlertMessege.showAlert(
                                    context,
                                    title: currentUserController.userModel.value?.data?.planName ?? 'Basic',
                                    cancelTap: () {
                                      context.pop();
                                    },
                                    imageIcon: AppImages.membershipIcon,
                                    confirmTap: () {
                                      context.push(AppRoutes.SUBSCRIPTION_SCREEN,extra: {
                                        "origin": "update_bio",
                                      });
                                    },
                                  );
                                }
                              : () {
                                  controller.generateBio();
                                },
                          backgroundColor: AppColors.chatBlueGrey,
                          text: 'Generate Bio',
                          textColor: AppColors.white,
                          borderRadius: MediaQuery.of(context).size.width * .035,
                          height: MediaQuery.of(context).size.width * .08,
                          width: MediaQuery.of(context).size.width * .4,
                          borderSide:
                              BorderSide(color: AppColors.chatPink, width: 1),
                          iconData: Icons.refresh,
                        );
                }),
                Spacer(),
                CustomElevatedButton(
                    text: "Submit",
                    onPressed: () {
                      if (controller.bioController.text.isNotEmpty) {
                        controller.updateBioDetail(context);
                      } else {
                        Fluttertoast.showToast(msg: "Please add your bio");
                      }
                    }),
                SizedBox(height: height * 0.09)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
