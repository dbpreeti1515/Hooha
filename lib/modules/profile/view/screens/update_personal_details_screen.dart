import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/common/my_text_field.dart';

class UpdatePersonalDetailScreen extends StatelessWidget {
  const UpdatePersonalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = AppSizer.width;
    final UpdateProfileController controller =
        Get.find<UpdateProfileController>();

    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      appBar: CustomAppBar(title: '', context: context, isBackIcon: true),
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
              ),

              // Last Name TextField
              SizedBox(height: AppSizer.vertical10),
              MyTextFiled(
                controller: controller.lastNameController,
                hintText: "Your last name",
                title: "Last name",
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
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: width * 0.01),
              //   child: MySFText(
              //     text: "Gender",
              //     fontSize: AppSizer.fontSize14,
              //     color: AppColors.white,
              //   ),
              // ),
              // SizedBox(height: AppSizer.vertical5),
              // Row(
              //   children: [
              //     CustomDropdownRadioButton(
              //       value: regController.isMale,
              //       label: "Male",
              //       onTap: () {
              //         regController.updateGender('Male');
              //       },
              //     ),
              //     SizedBox(width: width * 0.05),
              //     CustomDropdownRadioButton(
              //       value: regController.isFemale,
              //       label: "Female",
              //       onTap: () {
              //         regController.updateGender('Female');
              //       },
              //     ),
              //     SizedBox(width: width * 0.05),
              //     CustomDropdownRadioButton(
              //       value: regController.isOthers,
              //       label: "Others",
              //       onTap: () {
              //         regController.updateGender('Others');
              //       },
              //     )
              //   ],
              // ),

              // Nationality Dropdown
              // SizedBox(height: AppSizer.vertical10),
              // MySFText(
              //   text: "Select Your Nationality",
              //   fontSize: AppSizer.fontSize14,
              //   color: AppColors.white,
              // ),
              // SizedBox(height: AppSizer.vertical5),
              // Obx(() {
              //   regController.selectedNationality.value;
              //   return CustomeDropDownWidget(
              //     list: regController.nationality
              //         .map((month) => CustomDropdownModel(text: month))
              //         .toList(),
              //     hint: "Select Nationality",
              //     onSelected: (value, icon) {
              //       regController.selectedNationality.value = value;
              //     },
              //   );
              // }),

              // Next Button
              SizedBox(height: AppSizer.vertical20),
            ],
          ),
        ),
      ),
      floatingActionButton: CustomElevatedButton(
        text: "Save",
        onPressed: () {
          controller.updatePersonalDetail(context);
        },
        buttonColor: AppColors.primary,
        textColor: AppColors.offWhite,
        buttonWidth: width * .9,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
