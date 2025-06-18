import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../widget/custom_floating_action_button.dart';
import '../widget/custom_unbounded_textfield.dart';
import '../widget/custom_wrap_clips.dart';


class BioEdJobScreen extends StatefulWidget {
  const BioEdJobScreen({super.key});

  @override
  _BioEdJobScreenState createState() => _BioEdJobScreenState();
}

class _BioEdJobScreenState extends State<BioEdJobScreen> {
  TextEditingController bioController = TextEditingController();
  TextEditingController jobController = TextEditingController();

  String selectedEducationLevel = "College/High School";

  List<String> educationLevels = [
    "College/High School",
    "Bachelors",
    "Masters",
    "Ph.D.",
    "Others"
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and Icon
              // Title and Description
              Row(
                children: [
                  MyMarkoOneText(
                    text: "Spill the Tea",
                    fontSize: AppSizer.fontSize20,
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
              MySFText(
                text: "Personal Details",
                fontSize: AppSizer.fontSize18,
                color: AppColors.pink,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 10),
              CustomUnboundedTextField(
                controller: bioController,
                hintText: "Write a few sentences about you ...",
                maxLines: 3,
                maxLengthText: "Max : 50 characters",
              ),

              // Education Level Section
              SizedBox(height: 20),
              MySFText(
                text: "Education level :",
                fontSize: 18,
                color: AppColors.pink,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 10),
              CustomWrapClip(
                items: educationLevels,
                onItemSelected: (selected) {
                  setState(() {
                    selectedEducationLevel = selected;
                  });
                },
              ),

              // Job Field
              SizedBox(height: 20),
              MySFText(
                text: "Job",
                fontSize: 18,
                color: AppColors.pink,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 10),
              CustomUnboundedTextField(
                controller: jobController,
                hintText: "Share a bit about what you do! This can help others get to know you better.",
                maxLines: 4,
                maxLengthText: "Max : 250 characters",
              ),

              // Next Button
              SizedBox(height: 20),
              CustomFloatingActionButton(
                onPressed: () {
                  // Handle your next action here
                },
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30), // Optional padding
                size: 40, context: context, // Optional icon size
              ),
            ],
          ),
        ),
      ),
    );
  }
}
