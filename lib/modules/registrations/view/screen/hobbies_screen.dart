import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/registrations/view/widget/max_photo_bottom_sheet.dart';
import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_list.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/enum.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Assuming MySFText is defined
import '../../../../utils/components/AppBar/common_app_bar.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/reg_controller.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_wrap_clips.dart'; // Assuming AppSizer is defined

class HobbiesScreen extends StatelessWidget {
  final RegController controller = Get.find();
  final AppStatusController appStatusController = Get.find();

  HobbiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // var appStatus = appStatusController.appStatus.value?.data?.appStatus;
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
                  text: "Pick your top hobbies – we’ll match the vibe!",
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.white,
                ),
                SizedBox(height: AppSizer.vertical10),
                hobbiesTitle(
                    icon: AppImages.ic_adventures, text: "Adventure & Sports"),
                SizedBox(height: AppSizer.vertical5),
                CustomWrapClipHobbies(
                  items: AppList.hobbies,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical20),
                hobbiesTitle(
                    icon: AppImages.ic_creatives,
                    text: "Creative arts & Performance"),
                SizedBox(height: AppSizer.vertical5),
                CustomWrapClipHobbies(
                  items: AppList.learningAndIntellectualActivities,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical20),
                hobbiesTitle(
                    icon: AppImages.ic_social_culture,
                    text: "Social & Cultural Activities"),
                SizedBox(height: AppSizer.vertical5),
                CustomWrapClipHobbies(
                  items: AppList.socialAndCulturalActivities,
                  controller: controller,
                ),
                SizedBox(height: AppSizer.vertical30),
                hobbiesTitle(
                    icon: AppImages.ic_learning_intelluctual,
                    text: "Learning & Intellectual Activities"),
                SizedBox(height: AppSizer.vertical5),
                CustomWrapClipHobbies(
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
            final count = controller.selectedHobbies.length;

            if (count == 0) {
              AppSnackBar.showSnackbar(
                context: context,
                title: "Please select at least one hobby",
                type: SnackbarType.error,
              );
            } else if (appStatusController.appStatus.value?.data?.appStatus ==
                true ) {
              await controller.submitProfile(context);
            } else if (count > 3) {
              maxPhotoBottomSheet(context,
                  type: 'Hobbies',
                  reason: "But you're more than just 3 vibes.",
                  message: "to unlock more & find your true tribe.");
            } else {
              await controller.submitProfile(context);
            }
          },
        ));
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
// Widget CustomWrapClip({
//   required List<String> items,
//   required HobbiesController controller,
//    bool? isWithoutIcon = false,
// }) {
//   return Wrap(
//     spacing: AppSizer.horizontal10, // Horizontal space between items
//     runSpacing: AppSizer.vertical10, // Vertical space between items
//     children: items.map((item) {
//       return Obx(() {
//         bool isSelected = controller.selectedHobby.value == item;
//         return GestureDetector(
//           onTap: () => controller.setSelectedHobby(item),
//           child: Container(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSizer.width * 0.04, vertical: AppSizer.height * 0.01),
//             decoration: BoxDecoration(
//               color: isSelected ? AppColors.white : Colors.transparent,
//               borderRadius: BorderRadius.circular(15),
//               border: Border.all(
//                 color: isSelected ? AppColors.white : Colors.white,
//               ),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 MySFText(
//                   text: item,
//                   color: isSelected ? AppColors.black : AppColors.white,
//                   fontSize: AppSizer.fontSize14, // Dynamically adjusting font size
//                 ),
//                 SizedBox(width: 5), // Space between text and the plus icon
//                 isWithoutIcon??false ? Icon(
//                   Icons.add, // The plus icon
//                   color: isSelected ? AppColors.black : AppColors.white,
//                   size: AppSizer.fontSize14, // Adjusting icon size based on font size
//                 ) : SizedBox(),
//               ],
//             ),
//           ),
//         );
//       });
//     }).toList(),
//   );
// }
