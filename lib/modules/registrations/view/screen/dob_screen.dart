import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/registrations/controller/dob_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_list.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/common/custom_dropdown.dart'; // Custom dropdown widget
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_text.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/components/AppBar/common_app_bar.dart';
import '../widget/custom_floating_action_button.dart'; // Import AppSizer

class DateOfBirthScreen extends StatelessWidget {
  DateOfBirthScreen({super.key});

  String selectedMonth = "Jan";

  String selectedDate = "01";

  String selectedYear = "1990";

  var dobController = Get.put(DobController());

  @override
  Widget build(BuildContext context) {
    var height = AppSizer.height;
    var width = AppSizer.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C), // Set background color
      appBar: CommonAppBar(
        title: "",
        showBack: true,
      ),
      body: SafeArea(
        child: Container(
          height: height,
          child: Stack(
            children: [
              Positioned(
                  top: height * 0.25,
                  child: Obx(() {
                    return dobController.showZodiac.value
                        ? Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              //  SizedBox(height: AppSizer.vertical40),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.051,
                                ),
                                child: MyMarkoOneText(
                                    text: "Your Zodiac",
                                    color: Colors.white,
                                    fontSize: AppSizer.fontSize20),
                              ),
                              SizedBox(height: AppSizer.vertical20),
                              // Image.network(dobController.zodiacImage, height: height*0.15,),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Image.network(
                                    dobController.zodiacImage,
                                    height: height * 0.2,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.34,
                                    ),
                                    child: MyMarkoOneText(
                                        text: dobController.zodiacSign,
                                        color: AppColors.pink,
                                        fontSize: AppSizer.fontSize26),
                                  ),
                                ],
                              ),
                              SizedBox(height: AppSizer.vertical10),
                            ],
                          )
                        : SizedBox();
                  })),
              SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: width * 0.05,
                    right: width * 0.05,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      //   SizedBox(height: AppSizer.vertical20),

                      // Title and Icon
                      MyMarkoOneText(
                        text: "Born to Shine ✨",
                        fontSize: AppSizer.fontSize20,
                        color: AppColors.white,
                      ),

                      SizedBox(height: AppSizer.vertical10),

                      // Description
                      MySFText(
                        text:
                            "Drop your birthday and let the stars spill the tea.",
                        fontSize: AppSizer.fontSize14,
                        color: AppColors.white,
                      ),

                      SizedBox(height: AppSizer.vertical10),
                      MySFText(
                        text: "Date of Birth:",
                        fontSize: AppSizer.fontSize14,
                        color: AppColors.white,
                      ),
                      SizedBox(height: AppSizer.vertical5),
                      // Date of Birth Dropdowns inside a horizontally scrollable Row
                      SingleChildScrollView(
                        scrollDirection:
                            Axis.horizontal, // Allow horizontal scrolling
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: width * 0.03,
                          children: [
                            // Month Dropdown
                            Container(
                              width: (width / 3 -
                                  width *
                                      0.06), // Ensure the dropdown has a finite width
                              child: CustomeDropDownWidget(
                                list: AppList.months
                                    .map((month) =>
                                        CustomDropdownModel(text: month))
                                    .toList(),
                                hint: "Month",
                                onSelected: (value, icon) {
                                  selectedMonth = value;
                                  dobController.month.value = value;
                                  // dobController.zodaicCheck(context);
                                },
                              ),
                            ),

                            // Date Dropdown
                            Container(
                              width: (width / 3 -
                                  width *
                                      0.06), // Ensure the dropdown has a finite width
                              child: CustomeDropDownWidget(
                                list: AppList.dates
                                    .map((date) =>
                                        CustomDropdownModel(text: date))
                                    .toList(),
                                hint: "Date",
                                onSelected: (value, icon) {
                                  selectedDate = value;
                                  dobController.date.value = selectedDate;
                                  // dobController.zodaicCheck(context);
                                },
                              ),
                            ),

                            // Year Dropdown
                            Container(
                              width: (width / 3 -
                                  width *
                                      0.06), // Ensure the dropdown has a finite width
                              child: CustomeDropDownWidget(
                                list: AppList.years
                                    .map((year) =>
                                        CustomDropdownModel(text: year))
                                    .toList(),
                                hint: "Year",
                                onSelected: (value, icon) {
                                  selectedYear = value;
                                  dobController.year.value = selectedYear;
                                  dobController.zodaicCheck(context);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSizer.vertical30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: CustomFloatingActionButton(
        context: context,
        onPressed: () {
          dobController.addDob(context);
        },
      ),
    );
  }
}
