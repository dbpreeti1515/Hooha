import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/registrations/controller/reg_controller.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../../utils/components/AppBar/common_app_bar.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_unbounded_textfield.dart';
import '../widget/custom_wrap_clips.dart';

class BioEdJobScreen extends StatelessWidget {
  BioEdJobScreen({super.key});

  final RegController controller = Get.find();
  final formKey = GlobalKey<FormState>();
  final AppStatusController appStatusController = Get.find();
  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
          backgroundColor: Color(0xFF0B022C),
          appBar: CommonAppBar(title: " ", showBack: true),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and Icon
                    // Title and Description
                    Row(
                      children: [
                        MyMarkoOneText(
                          text: "Spill the Tea",
                          fontSize: AppSizer.fontSize22,
                          color: AppColors.white,
                        ),
                        SizedBox(width: AppSizer.horizontal10),
                        SvgPicture.asset(
                          AppSvg.ic_coffee,
                          width: AppSizer.width * 0.03,
                          height: AppSizer.height * 0.03,
                        ),
                      ],
                    ),
                    SizedBox(height: AppSizer.vertical5),
                    MySFText(
                      text: "A little about you, to begin the journey.",
                      fontSize: AppSizer.fontSize14,
                      color: AppColors.white,
                    ),
                    SizedBox(height: AppSizer.vertical20),
      
                    // Personal Details Heading
                    Row(
                      children: [
                        MySFText(
                          text: "Bio",
                          fontSize: AppSizer.fontSize20,
                          color: AppColors.pink,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(width: AppSizer.horizontal5),
                        appStatus == true
                            ? MySFText(
                                text: "(Required for app functionality)",
                                fontSize: AppSizer.fontSize14,
                                color: AppColors.white,
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
      
                    // SizedBox(height: AppSizer.vertical2),
                    customUnboundedTextField(
                      controller: controller.bioController,
                      hintText: "Write a few sentences about you ...",
                      maxLines: 3,
                      maxCharacters: 225,
                      maxLengthText: "Max : 250 characters",
                    ),
      
                    Obx(() {
                      return controller.isLoading.value
                          ? CircularProgressIndicator()
                          : ReusableButton(
                              onTap: () {
                                controller.generateBio();
                                print(  "****************************${controller.bioController.text}");
                              },
                              backgroundColor: AppColors.chatBlueGrey,
                              text: 'Generate Bio',
                              textColor: AppColors.white,
                              borderRadius:
                                  MediaQuery.of(context).size.width * .035,
                              height: MediaQuery.of(context).size.width * .08,
                              width: MediaQuery.of(context).size.width * .4,
                              borderSide:
                                  BorderSide(color: AppColors.chatPink, width: 1),
                              iconData: Icons.refresh,
                            );
                    }),
                    // Education Level Section
                    SizedBox(height: AppSizer.vertical10),
      
                    Row(
                      children: [
                        MySFText(
                          text: "Education level :",
                          fontSize: AppSizer.fontSize20,
                          color: AppColors.pink,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(width: AppSizer.horizontal5),
                        appStatus == true
                            ? MySFText(
                                text: "(Optional)",
                                fontSize: AppSizer.fontSize14,
                                color: AppColors.white,
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    SizedBox(height: 10),
                    CustomWrapClip(
                      items: controller.educationLevels,
                      controller: controller,
                    ),
      
                    // Job Field
                    SizedBox(height: AppSizer.vertical10),
                    Row(
                      children: [
                        MySFText(
                          text: "Job",
                          fontSize: AppSizer.fontSize20,
                          color: AppColors.pink,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(width: AppSizer.horizontal5),
                        appStatus == true
                            ? MySFText(
                                text: "(Optional)",
                                fontSize: AppSizer.fontSize14,
                                color: AppColors.white,
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
      
                    SizedBox(height: AppSizer.vertical2),
                    customUnboundedTextField(
                      controller: controller.jobController,
                      hintText:
                          "Share a bit about what you do! This can help others get to know you better.",
                      maxLines: 1,
                      maxCharacters: 50,
                      maxLengthText: "Max : 50 characters",
                    ),
                  ],
                ),
              ),
            ),
          ),
          floatingActionButton: CustomFloatingActionButton(
            onPressed: appStatus == true ? 
            () {
              controller.checkBioJobEdAndNavigateOptional(context);
            } :
            
             () {
              log("first name : ${controller.firstNameController.text}");
              log("last name : ${controller.lastNameController.text}");
              log("gender : ${controller.isMale.value}, ${controller.isFemale.value}, ${controller.isOthers.value}");
              log("nationality : ${controller.selectedNationality.value}");
              log(" length of bio : ${controller.bioController.text.length}");
              controller.checkBioJobEdAndNavigate(context);
            },
            context: context,
          )),
    );
  }
}

// class EducationLevelSelection extends StatelessWidget {
//   final RegController controller = Get.put(RegController());

//   @override
//   Widget build(BuildContext context) {
//     List<String> educationLevels = [
//       "College/High School",
//       "Bachelors",
//       "Masters",
//       "Ph.D.",
//       "Others"
//     ];

//     return Wrap(
//       spacing: AppSizer.horizontal10, // Horizontal space between items
//       runSpacing: AppSizer.vertical10, // Vertical space between items
//       children: educationLevels.map((item) {
//         return Obx(() {
//           bool isSelected = controller.selectedEducationLevel.value == item;
//           return GestureDetector(
//             onTap: () => controller.setSelectedLevel(item),
//             child: Container(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSizer.width * 0.04,
//                   vertical: AppSizer.height * 0.01),
//               decoration: BoxDecoration(
//                 color: isSelected ? AppColors.primary : Colors.transparent,
//                 borderRadius: BorderRadius.circular(15),
//                 border: Border.all(
//                   color: isSelected ? AppColors.primary : Colors.white,
//                 ),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   MySFText(
//                     text: item,
//                     color: isSelected ? AppColors.white : AppColors.white,
//                     fontSize: AppSizer
//                         .fontSize14, // Dynamically adjusting font size using AppSizer
//                   ),
//                   SizedBox(width: 5), // Space between text and the plus icon
//                   Icon(
//                     Icons.add, // The plus icon
//                     color: isSelected ? AppColors.white : AppColors.white,
//                     size: AppSizer
//                         .fontSize14, // Adjusting icon size based on font size
//                   ),
//                 ],
//               ),
//             ),
//           );
//         });
//       }).toList(),
//     );
//   }
// }
