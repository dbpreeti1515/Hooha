import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/profile/controller/update_profile_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Assuming MySFText is defined
import '../../../registrations/view/widget/custom_unbounded_textfield.dart';

class UpdateJobScreen extends StatelessWidget {
  UpdateJobScreen({super.key});

  final UpdateProfileController controller = Get.put(UpdateProfileController());
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Get.delete<UpdateProfileController>();
        }
      },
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
              MySFText(
                text: "Job",
                fontSize: AppSizer.fontSize22,
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: AppSizer.vertical5),
              MySFText(
                text:
                    "Share a bit about what you do! This can help others get to know you better.",
                fontSize: AppSizer.fontSize14,
                color: AppColors.white,
              ),
              SizedBox(height: AppSizer.vertical10),
              customUnboundedTextField(
                controller: controller.jobController,
                maxLines: 1,
                hintText:
                    "Marketing Specialist at a tech startup. I work on campaigns and love exploring new strategies to reach people.",
                maxCharacters: 50,
                maxLengthText: "Max : 50 characters",
              ),
              Spacer(),
              CustomElevatedButton(
                  text: "Submit",
                  onPressed: () {
                    if (controller.jobController.text.isNotEmpty) {
                      controller.updateJobDetail(context);
                    } else {
                      Fluttertoast.showToast(msg: "Please add your job");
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
