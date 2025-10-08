import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/common/my_text_field.dart';
import 'package:hooha/validator/validator.dart';

class UpdatePersonalDetailScreen extends StatelessWidget {
  const UpdatePersonalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = AppSizer.width;
    final UpdateProfileController controller =
        Get.put(UpdateProfileController());
    final formKey = GlobalKey<FormState>();
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Get.delete<UpdateProfileController>();
        }
      },
      child: Form(
        key: formKey,
        child: Scaffold(
          backgroundColor: Color(0xFF0B022C),
          appBar: CustomAppBar(
            title: '',
            context: context,
            isBackIcon: true,
            onBackPress: () {
              Get.delete<UpdateProfileController>();
              context.pop();
            },
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                left: width * 0.05,
                right: width * 0.05,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSizer.vertical1),
              
                  // Title and Description
                  MySFText(
                    text: "Personal Detail",
                    fontSize: AppSizer.fontSize32,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: AppSizer.horizontal10),
                  SizedBox(height: AppSizer.vertical5),
                  MySFText(
                    text:
                        "Select all that describe you so we can match your profile with like-minded people and show you relevant connections.",
                    fontSize: AppSizer.fontSize12,
                    color: AppColors.white,
                    maxLines: 2,
                  ),
                  SizedBox(height: AppSizer.vertical20),
              
                  // Personal Details Heading
                  MySFText(
                    text: "Personal Details",
                    fontSize: AppSizer.fontSize18,
                    color: AppColors.pink,
                    fontWeight: FontWeight.w600,
                  ),
              
                  // First Name TextField
                  SizedBox(height: AppSizer.vertical10),
                  MyTextFiled(
                    controller: controller.firstNameController,
                    hintText: "Your first name",
                    title: "First name",
                    validator: Validator.validateName,
                  ),
              
                  // Last Name TextField
                  SizedBox(height: AppSizer.vertical10),
                  MyTextFiled(
                    controller: controller.lastNameController,
                    hintText: "Your last name",
                    title: "Last name",
                    validator: Validator.validateName,
                  ),
              
                  // Gender Selection using GetX Checkbox
                  SizedBox(height: AppSizer.vertical10),
                  MyTextFiled(
                    suffixIconImg: Icons.lock,
                    readOnly: true,
                    controller: controller.emailController,
                    hintText: "Email",
                    title: "Email address",
                  ),
                  // Next Button
                  SizedBox(height: AppSizer.vertical20),
                ],
              ),
            ),
          ),
          floatingActionButton: CustomElevatedButton(
            text: "Save",
            onPressed: () {
              if (formKey.currentState!.validate()) {
                controller.updatePersonalDetail(context);
              }
            },
            buttonColor: AppColors.primary,
            textColor: AppColors.offWhite,
            buttonWidth: width * .9,
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        ),
      ),
    );
  }
}
