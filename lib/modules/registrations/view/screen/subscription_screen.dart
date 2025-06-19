import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/constants/app_images.dart';

import '../../../../utils/constants/app_svg.dart';

class SubscriptionScreen extends StatelessWidget {
  final RxDouble selectedSliderValue = 15.0.obs; // Observable for slider value
  final RxString planType = "Free Plan - Try it Out!".obs;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.09),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and Description
              Row(
                children: [
                  MySFText(
                    text: "Unlock More Magic ✨",
                    fontSize: AppSizer.fontSize22,
                    color: AppColors.white,
                  ),
                ],
              ),
              SizedBox(height: AppSizer.vertical5),
              MySFText(
                text: "Pick your top hobbies – we'll match the vibe!",
                fontSize: AppSizer.fontSize14,
                color: AppColors.white,
              ),
              SizedBox(height: AppSizer.vertical20),

              // Card with background image
              Stack(
                children: [
                  Container(
                    width: width,
                    height: height * 0.3,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImages.subscription_card_bg),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    top: 10,
                    child: Image.asset(
                      AppImages.ic_horoscope, // You can use the corresponding image
                      width: 40,
                      height: 40,
                    ),
                  ),
                  Positioned(
                    right: 10,
                    top: 10,
                    child: Image.asset(
                      AppImages.ic_horoscope, // You can use the corresponding image
                      width: 40,
                      height: 40,
                    ),
                  ),
                  Positioned(
                    left: 10,
                    bottom: 10,
                    child: MySFText(
                      text: planType.value,
                      fontSize: AppSizer.fontSize18,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSizer.vertical10),

              // Slider to choose the price
              Obx(() => Column(
                children: [
                  MySFText(
                    text: "\$${selectedSliderValue.value.toStringAsFixed(2)} / Month",
                    color: AppColors.white,
                    fontSize: AppSizer.fontSize20,
                  ),
                  Slider(
                    min: 1.0,
                    max: 50.0,
                    divisions: 49,
                    value: selectedSliderValue.value,
                    onChanged: (newValue) {
                      selectedSliderValue.value = newValue;
                    },
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.white.withOpacity(0.5),
                  ),
                ],
              )),

              SizedBox(height: AppSizer.vertical20),

              // List of plan features
              MySFText(
                text: "Features",
                fontSize: AppSizer.fontSize18,
                color: AppColors.pink,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: AppSizer.vertical5),
              ListView(
                shrinkWrap: true,
                children: [
                  featureCard("Daily Horoscope Matches", 3),
                  featureCard("Advanced Hobby Filters", 3),
                  featureCard("Daily Messages", 100),
                  featureCard("Photo Uploads", 3),
                  featureCard("See Who Likes You", 3),
                  featureCard("Audio/Video Call", 'X'),
                ],
              ),

              // Choose Plan Button
              SizedBox(height: AppSizer.vertical20),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  onPressed: () {},
                  child: MySFText(
                    text: "Choose this plan",
                    color: AppColors.white,
                    fontSize: AppSizer.fontSize16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget featureCard(String text, dynamic value) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizer.vertical5),
      child: Row(
        children: [
          Image.asset(
            AppImages.ic_horoscope,
            width: 20,
            height: 20,
          ),
          SizedBox(width: AppSizer.horizontal10),
          MySFText(
            text: "$text : $value",
            fontSize: AppSizer.fontSize14,
            color: AppColors.white,
          ),
        ],
      ),
    );
  }
}
