import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Assuming MySFText is defined
import '../../../../routes/app_pages.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/bio_ed_job_controller.dart';
import '../../controller/hobbies_controller.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_wrap_clips.dart'; // Assuming AppSizer is defined

class HobbiesScreen extends StatelessWidget {
  final HobbiesController controller = Get.put(HobbiesController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    List<String> hobbies = [
      "Sports",
      "Adventure Activities",
      "Competitive Games",
      "Travel",
      "Exercise",
      "Gym",
      "Outdoor Adventures",
      "Hiking",
    ];
    List<String> competitiveGamesMusicPerformingArts = [
      "Competitive Games",
      "Music",
      "Performing Arts",
      "Fashion",
      "Leadership Activities",
      "Social Activities",
      "Singing",
      "Painting",
      "Makeup Artist",
      "Singing",
      "Dance",
    ];

    List<String> learningAndIntellectualActivities = [
      "Writing",
      "Reading",
      "Learning New Language",
      "Puzzles",
      "Caching",
      "Leadership",
      "Philosophy",
      "Deep Conversations",
      "Strategy Game",
    ];

    List<String> socialAndCulturalActivities = [
      "Socializing",
      "Social Activities",
      "Volunteering",
      "Cultural Events",
      "Counselling",
      "Leadership Activities",
      "Social Gatherings",
    ];

    List<String> craftHealthAndWellness = [
      "Gardening",
      "Cooking",
      "Baking",
      "Home Decor",
      "DIY Crafts",
      "Organizing",
      "Fitness",
      "Yoga",
      "Health & Wellness",
      "Mediation",
      "Technology Projects",
      "Innovation",
      "Research",
      "Problem-Solving",
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, vertical: height * 0.09),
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
              SizedBox(height: AppSizer.vertical20),

              HobbiesTitle(icon: AppImages.ic_adventures, text: "Adventure & Sports"),
              SizedBox(height: AppSizer.vertical5),
              CustomWrapClipHobbies(
                items: hobbies, // Adventure & Sports section
                controller: controller,
              ),

              SizedBox(height: AppSizer.vertical20),

              HobbiesTitle(icon: AppImages.ic_creatives, text: "Creative arts & Performance"),
              SizedBox(height: AppSizer.vertical5),
              CustomWrapClipHobbies(
                items:
                    learningAndIntellectualActivities, // Creative Arts section
                controller: controller,
              ),

              SizedBox(height: AppSizer.vertical20),

              HobbiesTitle(icon: AppImages.ic_social_culture, text: "Social & Cultural Activities"),
              SizedBox(height: AppSizer.vertical5),
              CustomWrapClipHobbies(
                items:
                    socialAndCulturalActivities, // Learning & Intellectual section
                controller: controller,
              ),

              SizedBox(height: AppSizer.vertical30),

              HobbiesTitle(icon: AppImages.ic_learning_intelluctual, text: "Learning & Intellectual Activities"),
              SizedBox(height: AppSizer.vertical5),
              CustomWrapClipHobbies(
                items:
                    craftHealthAndWellness, // Learning & Intellectual section
                controller: controller,
              ),

              SizedBox(height: AppSizer.vertical30),
            ],
          ),
        ),
      ),
        floatingActionButton: CustomFloatingActionButton(
          onPressed: () {
            context.push(AppRoutes.SUBSCRIPTION_SCREEN);
          },
          padding:  EdgeInsets.symmetric(vertical: height*0.061, horizontal: width*0.05),
          size: 40, context: context, // Optional icon size
        )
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
