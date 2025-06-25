import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Assuming MySFText is defined
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/update_hobbies_controller.dart';
import '../../../registrations/controller/hobbies_controller.dart';
import '../../../registrations/view/widget/custom_floating_action_button.dart';
import '../../../registrations/view/widget/custom_unbounded_textfield.dart';
import '../../../registrations/view/widget/custom_wrap_clips.dart';
import '../../../registrations/view/widget/custom_dropdown_widget.dart';

class UpdateGenderScreen extends StatelessWidget {
  final UpdateHobbiesController controller = Get.put(UpdateHobbiesController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final RxBool isMale = false.obs; // GetX Controller for Gender Selection
    final RxBool isFemale = false.obs;
    final RxBool isOthers = false.obs;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: "", context: context, isBackIcon: true),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MySFText(
                  text: "My Gender",
                  fontSize: AppSizer.fontSize22,
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
            SizedBox(height: AppSizer.vertical5),
            MySFText(
              text: "Select all that describe you so we can match your profile with like-minded people and show you relevant connections.",
              fontSize: AppSizer.fontSize14,
              color: AppColors.white,
            ),
            SizedBox(height: AppSizer.vertical10),
            SizedBox(height: AppSizer.vertical5),
            Column(
              children: [
                CustomRadioButtonFullWidth(
                  value: isMale,
                  label: "Male",
                  onTap: () {
                    isMale.toggle();
                    isFemale.value = false;
                    isOthers.value = false;
                  },
                ),
                SizedBox(height: height * 0.03),
                CustomRadioButtonFullWidth(
                  value: isFemale,
                  label: "Female",
                  onTap: () {
                    isFemale.toggle();
                    isMale.value = false;
                    isOthers.value = false;
                  },
                ),
                SizedBox(height: height * 0.03),
                CustomRadioButtonFullWidth(
                  value: isOthers,
                  label: "Others",
                  onTap: () {
                    isOthers.toggle();
                    isMale.value = false;
                    isFemale.value = false;
                  },
                ),
              ],
            ),


            Spacer(),
            CustomElevatedButton(text: "Save", onPressed: (){context.push(AppRoutes.UPDATE_EDUCATION_SCREEN);}),

            SizedBox(height: height * 0.09)
          ],
        ),
      ),

    );
  }
}


