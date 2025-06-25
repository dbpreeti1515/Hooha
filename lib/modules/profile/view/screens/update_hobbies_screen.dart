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
import '../../../registrations/controller/hobbies_controller.dart';
import '../../../registrations/view/widget/custom_floating_action_button.dart';
import '../../../registrations/view/widget/custom_wrap_clips.dart';
import '../../controller/update_hobbies_controller.dart';
import '../widgets/custom_update_hobies_clip.dart';

class HobbiesUpdateScreen extends StatelessWidget {
  final UpdateHobbiesController controller = Get.put(UpdateHobbiesController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Map<String, List<String>> hobbies = {
      'title': [
        "Card Games",
        "Drawing",
        "Yoga",
        "Traveling",
        "Board Games",
        "Shopping",
        "Movie/Web Series",
        "Riding",
        "Camping",
        "Dancing",
        "Skin Care"
      ],
      'icon': [
        AppImages.ic_cards,
        AppImages.ic_drawing,  // Assuming you have an icon for "Drawing"
        AppImages.ic_yoga,
        AppImages.ic_traveling,
        AppImages.ic_board_games,
        AppImages.ic_shoppings,
        AppImages.ic_movies,  // Assuming you have an icon for "Movie/Web Series"
        AppImages.ic_riding,
        AppImages.ic_camping,
        AppImages.ic_dancing,
        AppImages.ic_skin_care
      ],
    };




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
                text: "Add up to 3 Hobbies to your Profile to help you find people who share what you love",
                fontSize: AppSizer.fontSize14,
                color: AppColors.white,
              ),

              SizedBox(height: AppSizer.vertical20),
              CustomUpdateHobiesClip(
                items: hobbies, // Adventure & Sports section
                controller: controller,

              ),

              Spacer(),
              CustomElevatedButton(text: "Save", onPressed: (){context.push(AppRoutes.UPDATE_BIO_SCREEN); }),
              SizedBox(height: AppSizer.vertical40)
            ],
          ),
        ),

    );
  }
}

Widget HobbiesTitle({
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
