import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Assuming MySFText is defined
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../../registrations/controller/hobbies_controller.dart';
import '../../../registrations/view/widget/custom_floating_action_button.dart';
import '../../../registrations/view/widget/custom_unbounded_textfield.dart';
import '../../../registrations/view/widget/custom_wrap_clips.dart';
import '../../controller/update_hobbies_controller.dart';
import '../widgets/custom_update_hobies_clip.dart';

class UpdateJobScreen extends StatelessWidget {
  final UpdateHobbiesController controller = Get.put(UpdateHobbiesController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    TextEditingController updateBioCOntroller = TextEditingController();


    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: "", context: context, isBackIcon: true),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,),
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
              text: "Share a bit about what you do! This can help others get to know you better.",
              fontSize: AppSizer.fontSize14,
              color: AppColors.white,
            ),
            SizedBox(height: AppSizer.vertical10),
            CustomUnboundedTextField(
              controller: updateBioCOntroller,
              hintText: "Marketing Specialist at a tech startup. I work on campaigns and love exploring new strategies to reach people.",
              maxLines: 3,
              maxCharacters: 50,
              maxLengthText: "Max : 50 characters",
            ),

            Spacer(),

            CustomElevatedButton(text: "Submit", onPressed: (){
              Navigator.pop(context);
            }),

            SizedBox(height: height * 0.09)
          ],
        ),
      ),

    );
  }
}


