import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/modules/profile/view/widgets/education_selection.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class UpdateEducationScreen extends StatelessWidget {
  UpdateEducationScreen({super.key});

  final UpdateProfileController controller = Get.put(UpdateProfileController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) =>
          Get.delete<UpdateProfileController>(),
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
                    text: "Education Level",
                    fontSize: AppSizer.fontSize22,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              SizedBox(height: AppSizer.vertical5),
              MySFText(
                text:
                    "Select all that describe you so we can match your profile with like-minded people and show you relevant connections.",
                fontSize: AppSizer.fontSize14,
                color: AppColors.white,
              ),
              SizedBox(height: AppSizer.vertical10),
              SizedBox(height: AppSizer.vertical5),
              MySFText(
                text: "Education Level",
                fontSize: AppSizer.fontSize20,
                color: AppColors.pink,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: AppSizer.vertical2),
              educationSelection(
                items: controller.educationLevels,
                controller: controller,
              ),
              Spacer(),
              CustomElevatedButton(
                  text: "Save",
                  onPressed: () {
                    if (controller.selectedEducationLevel.value.isEmpty) {
                      Fluttertoast.showToast(msg: "Please select an education level");
                      return;
                    }else{
                      controller.updateEducationDetail(context);
                    }
                  }),
              SizedBox(height: height * 0.09)
            ],
          ),
        ),
      ),
    );
  }
}
