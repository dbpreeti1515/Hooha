import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/utils/common/custom_dropdown.dart';
import 'package:hooha/utils/components/AppBar/common_app_bar.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_list.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/common/my_text_field.dart';
import 'package:hooha/utils/customTexts/my_text.dart';

import '../../controller/reg_controller.dart';
import '../widget/custom_dropdown_widget.dart';
import '../widget/custom_floating_action_button.dart'; // Custom text field

class PersonalDetailsScreen extends StatelessWidget {
  PersonalDetailsScreen({super.key});

  final RegController regController = Get.put(RegController());
  final AppStatusController appStatusController = Get.find();

  @override
  Widget build(BuildContext context) {
    // final height = AppSizer.height;
    final width = AppSizer.width;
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
            padding: EdgeInsets.only(
              left: width * 0.05,
              right: width * 0.05,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //    SizedBox(height: AppSizer.vertical20),
      
                // Title and Description
                Row(
                  children: [
                    MyMarkoOneText(
                      text: "Let's Get to Know You !",
                      fontSize: AppSizer.fontSize20,
                      color: AppColors.white,
                    ),
                    SizedBox(width: AppSizer.horizontal10),
                    SvgPicture.asset(
                      AppSvg.ic_profile_star,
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
                MySFText(
                  text: "Personal Details",
                  fontSize: AppSizer.fontSize18,
                  color: AppColors.pink,
                  fontWeight: FontWeight.w600,
                ),
      
                // First Name TextField
                // if (regController.firstNameController.text.isEmpty) ...[
                regController.isSocialLogin.value
                    ? SizedBox.shrink()
                    : SizedBox(height: AppSizer.vertical10),
                // First & Last Name (only if NOT social login)
                Obx(() {
                  if (regController.isSocialLogin.value) {
                    return SizedBox.shrink(); // hide
                  }
                  return Column(
                    children: [
                      SizedBox(height: AppSizer.vertical10),
                      MyTextFiled(
                        controller: regController.firstNameController,
                        hintText: "Your first name",
                        title: "First name",
                        onChanged: (value) {
                          regController.firstNameController.text = value;
                        },
                      ),
                      SizedBox(height: AppSizer.vertical10),
                      MyTextFiled(
                        controller: regController.lastNameController,
                        hintText: "Your last name",
                        title: appStatus == true ? "Last name (Optional)" : "Last name",
                        onChanged: (value) {
                          regController.lastNameController.text = value;
                        },
                      ),
                    ],
                  );
                }),
      
                // Gender Selection using GetX Checkbox
                SizedBox(height: AppSizer.vertical10),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                  child: MySFText(
                    text: appStatus == true ? "Gender (Required for app feature)" : "Gender",
                    fontSize: AppSizer.fontSize14,
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: AppSizer.vertical5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: CustomDropdownRadioButton(
                        value: regController.isMale,
                        label: "Male",
                        onTap: () => regController.updateGender('Male'),
                      ),
                    ),
                    Flexible(
                      child: CustomDropdownRadioButton(
                        value: regController.isFemale,
                        label: "Female",
                        onTap: () => regController.updateGender('Female'),
                      ),
                    ),
                    Flexible(
                      child: CustomDropdownRadioButton(
                        value: regController.isOthers,
                        label: "Others",
                        onTap: () => regController.updateGender('Others'),
                      ),
                    ),
                  ],
                ),
      
                // Nationality Dropdown
                SizedBox(height: AppSizer.vertical10),
                Row(
                  children: [
                    MySFText(
                      text: "Select Your Nationality",
                      fontSize: AppSizer.fontSize14,
                      color: AppColors.white,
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
      
                SizedBox(height: AppSizer.vertical5),
                Obx(() {
                  regController.selectedNationality.value;
                  return CustomeDropDownWidget(
                    list: AppList.nationality
                        .map((nationality) =>
                            CustomDropdownModel(text: nationality))
                        .toList(),
                    hint: "Select Nationality",
                    onSelected: (value, icon) {
                      FocusScope.of(context).unfocus();
                      regController.selectedNationality.value = value;
                    },
                  );
                }),
      
                // Next Button
                // SizedBox(height: AppSizer.vertical20),
              ],
            ),
          ),
        ),
        floatingActionButton: CustomFloatingActionButton(
          onPressed: appStatus == true
              ? () {
                  regController.checkProfileAndNavigateOptional(context);
                }
              : () {
                  regController.checkProfileAndNavigate(context);
                },
          context: context, // Optional icon size
        ),
      ),
    );
  }
}








// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooha/utils/common/custom_dropdown.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/constants/app_svg.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';
// import 'package:hooha/utils/constants/app_sizer.dart';
// import 'package:hooha/utils/common/custom_elevated_button.dart';
// import 'package:hooha/utils/common/my_text_field.dart';
// import 'package:hooha/utils/customTexts/my_text.dart';
//
// import '../../../../routes/app_pages.dart';
// import '../../../../utils/constants/app_images.dart';
// import '../widget/custom_dropdown_widget.dart';
// import '../widget/custom_floating_action_button.dart'; // Custom text field
//
// class PersonalDetailsScreen extends StatefulWidget {
//   const PersonalDetailsScreen({super.key});
//   @override
//   _PersonalDetailsScreenState createState() => _PersonalDetailsScreenState();
//
// }
//
// class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
//   String firstName = "";
//   String lastName = "";
//   String selectedNationality = "Select";
//   final RxBool isMale = false.obs; // GetX Controller for Gender Selection
//   final RxBool isFemale = false.obs;
//   final RxBool isOthers = false.obs;
//   String selectedMonth = "Jan";
//   String selectedDate = "01";
//   String selectedYear = "1990";
//
//   // Data for nationality, dates, and years
//   List<String> nationality = ["Singapore", "Malaysia", "Thailand", "Indonesia", "China", "India", "Japan", "South Korea", "United States", "United Kingdom"];
//   @override
//   Widget build(BuildContext context) {
//     var height = AppSizer.height;
//     var width = AppSizer.width;
//
//     return Scaffold(
//       backgroundColor: Color(0xFF0B022C),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.only(
//               left: width * 0.05,
//               right: width * 0.05,
//               top: height * 0.06
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: AppSizer.vertical20),
//
//               // Title and Description
//               Row(
//                 children: [
//                   MyMarkoOneText(
//                     text: "Let's Get to Know You !",
//                     fontSize: AppSizer.fontSize20,
//                     color: AppColors.white,
//                   ),
//                   SizedBox(width: AppSizer.horizontal10),
//                   SvgPicture.asset(
//                     AppSvg.ic_profile_star,
//                     width: AppSizer.width * 0.03,
//                     height: AppSizer.height * 0.03,
//                   ),
//                 ],
//               ),
//               SizedBox(height: AppSizer.vertical5),
//               MySFText(
//                 text: "A little about you, to begin the journey.",
//                 fontSize: AppSizer.fontSize14,
//                 color: AppColors.white,
//               ),
//               SizedBox(height: AppSizer.vertical20),
//
//               // Personal Details Heading
//               MySFText(
//                 text: "Personal Details",
//                 fontSize: AppSizer.fontSize18,
//                 color: AppColors.pink,
//                 fontWeight: FontWeight.w600,
//               ),
//
//               // First Name TextField
//               SizedBox(height: AppSizer.vertical10),
//               MyTextFiled(
//                 controller: TextEditingController(text: firstName),
//                 hintText: "Your first name",
//                 title: "First name",
//                 // onChanged: (value) {
//                 //   setState(() {
//                 //     firstName = value;
//                 //   });
//                 // },
//
//               ),
//
//               // Last Name TextField
//               SizedBox(height: AppSizer.vertical10),
//               MyTextFiled(
//                 controller: TextEditingController(text: lastName),
//                 hintText: "Your last name",
//                 title: "Last name",
//               ),
//
//               // Gender Selection using GetX Checkbox
//               SizedBox(height: AppSizer.vertical10),
//               Padding(
//                 padding:  EdgeInsets.symmetric(horizontal: width*0.01),
//                 child: MySFText(
//                   text: "Gender",
//                   fontSize: AppSizer.fontSize14,
//                   color: AppColors.white,
//                 ),
//               ),
//               SizedBox(height: AppSizer.vertical5),
//               Row(
//                 children: [
//                   CustomDropdownRadioButton(
//                     value: isMale,
//                     label: "Male",
//                     onTap: () {
//                       isMale.toggle();
//                       isFemale.value = false;
//                       isOthers.value = false;
//                     },
//                   ),
//                   SizedBox(width: width * 0.05),
//                   CustomDropdownRadioButton(
//                     value: isFemale,
//                     label: "Female",
//                     onTap: () {
//                       isFemale.toggle();
//                       isMale.value = false;
//                       isOthers.value = false;
//                     },
//                   ),
//                   SizedBox(width: width * 0.05),
//                   CustomDropdownRadioButton(
//                     value: isOthers,
//                     label: "Others",
//                     onTap: () {
//                       isOthers.toggle();
//                       isMale.value = false;
//                       isFemale.value = false;
//                     },
//                   ),
//                 ],
//               ),
//
//               // Nationality Dropdown
//               SizedBox(height: AppSizer.vertical10),
//               MySFText(
//                 text: "Select Your Nationality",
//                 fontSize: AppSizer.fontSize14,
//                 color: AppColors.white,
//               ),
//               SizedBox(height: AppSizer.vertical5),
//                CustomeDropDownWidget(
//                                       list: nationality.map((month) => CustomDropdownModel(text: month)).toList(),
//                                       hint: "Select Nationality",
//                                       onSelected: (value, icon) {
//                                         setState(() {
//                                           selectedMonth = value;
//                                         });
//                                       },
//                                     ),
//
//               // Next Button
//               SizedBox(height: AppSizer.vertical20),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButton: CustomFloatingActionButton(
//         padding:  EdgeInsets.symmetric(vertical: height*0.061, horizontal: width*0.05),
//         onPressed: () {
//           context.push(AppRoutes.BIO_ED_JOB_SCREEN);
//           print("--------------NEXT");
//           },
//         size: 40, context: context, // Optional icon size
//       )
//
//     );
//   }
// }