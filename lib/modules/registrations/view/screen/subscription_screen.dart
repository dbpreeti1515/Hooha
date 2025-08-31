import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_text.dart';

import '../../../../routes/app_pages.dart';
import '../../../../utils/components/AppBar/common_app_bar.dart';

// ignore: must_be_immutable
class SubscriptionScreen extends StatelessWidget {
  SubscriptionScreen({super.key});

  final RxDouble selectedSliderValue = 15.0.obs; // Observable for slider value
  final RxString planType = "Free Plan - Try it Out!".obs;
  // final List<String> _carouselImages = [
  //   'https://images.unsplash.com/photo-1520342868574-5fa3804e551c',
  //   'https://images.unsplash.com/photo-1522205408450-add114ad53fe',
  //   'https://images.unsplash.com/photo-1519125323398-675f0ddb6308',
  // ];

  // Initial selected index
  RxInt selectedIndex = 1.obs;

  // Define the gradient for the selected button
  final LinearGradient selectedGradient = LinearGradient(
    colors: [Color(0xFF48ABFF), Color(0xFFF44691)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Define the gradient for the unselected buttons
  final LinearGradient unselectedGradient = LinearGradient(
    colors: [
      Colors.transparent,
      Colors.transparent,
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
        appBar: CommonAppBar(title: " ", showBack: true),
        body: Stack(children: [
          Image.asset(
            AppImages.bg_subscription_screen,
            width: width,
            height: height,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.only(top: height * 0.05),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: AppColors.white,
                            size: AppSizer.width * 0.06,
                          ),
                        ),
                        SizedBox(width: AppSizer.horizontal10),
                        MySFText(
                          text: "Back",
                          fontSize: AppSizer.fontSize17,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                  ),
                  SubscribeCard(width, height, context),
                ],
              ),
            ),
          ),
        ]));
  }

  Widget featureCard(String text, dynamic value, String iconPath) {
    return Padding(
      padding: EdgeInsets.only(bottom: 0),
      child: Row(
        children: [
          Image.asset(
            iconPath,
            width: AppSizer.width * 0.05,
            height: AppSizer.height * 0.04,
          ),
          SizedBox(width: AppSizer.horizontal10),
          MySFText(
            text: "$text : $value",
            fontSize: AppSizer.fontSize15,
            color: AppColors.white,
          ),
        ],
      ),
    );
  }

  Widget SubscribeCard(double width, double height, BuildContext context) {
    return Stack(
      children: [
        Container(
          width: width,
          height: height * 0.9,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  AppImages.subscription_card_bg), // Image background
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        Positioned(
          top: AppSizer.vertical30,
          left: AppSizer.width * 0.085,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            // mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMarkoOneText(
                text: "Unlock More \nMagic ✨",
                fontSize: AppSizer.fontSize22,
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),

              SizedBox(height: AppSizer.vertical5),

              // 2) CAROUSEL SLIDER (added here)
              CorosoulSlider(width, height),
              SizedBox(height: AppSizer.vertical5),
              GradientButton("Upgrade Now", context),
              SizedBox(height: AppSizer.vertical5),
              featureCard("Daily Horoscope Matches", "Unlimited",
                  AppImages.ic_horoscope),
              featureCard("Advanced Hobby Filters", "10", AppImages.ic_target),
              featureCard("Daily Messages", "750", AppImages.ic_msg),
              featureCard("Photo Uploads", "8", AppImages.ic_camera_card),
              featureCard("See Who Likes You", "✅", AppImages.ic_love_gradient),
              featureCard("Audio/Video Call", "120 mins", AppImages.ic_call),
            ],
          ),
        ),
      ],
    );
  }

  Widget GradientButton(String text, BuildContext context) {
    final width = AppSizer.width;
    final height = AppSizer.height;
    return Stack(
      children: [
        GestureDetector(
            onTap: () {
              context.pushReplacement(AppRoutes.DASHBOARD_VIEW);
            },
            child: Image.asset(AppImages.chooseThePlanButton,
                width: width * 0.77, height: height * 0.09)),
        Positioned(
          top: 500,
          bottom: AppSizer.vertical30,
          left: AppSizer.horizontal44,
          right: AppSizer.horizontal44,
          child: MySFText(
            text: text,
            fontSize: AppSizer.fontSize15,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }

  // Widget CorosoulSlider(var width, var height) {
  //   return  Container(
  //     height: height * 0.3,
  //     width: width * 0.78,
  //     child: CarouselSlider(
  //       options: CarouselOptions(
  //         height:           height * 0.251,
  //         viewportFraction: 0.76,
  //         enlargeCenterPage: true,
  //         autoPlay:         true,
  //       ),
  //       items: _carouselImages.map((url) {
  //         return ClipRRect(
  //           borderRadius: BorderRadius.circular(12),
  //           child: Image.network(
  //             url,
  //             fit: BoxFit.cover,
  //             width: width * 0.6,
  //           ),
  //         );
  //       }).toList(),
  //     ),
  //   );
  //
  // }

  Widget CorosoulSlider(double width, double height) {
    // define your three plans inline
    final plans = [
      {
        'badge': AppImages.basicPlanIcon,
        'title': 'Free Plan - Try it Out!',
        'sub': 'Cancel Anytime',
      },
      {
        'badge': AppImages.plusPlanIcon,
        'title': '\$18/month',
        'sub': '',
      },
      {
        'badge': AppImages.goldPlanIcon,
        'title': '\$28/month',
        'sub': '',
      },
      {
        'badge': AppImages.platinumPlanIcon,
        'title': '\$38/month',
        'sub': '',
      },
    ];

    // final gradient = LinearGradient(
    //   begin: Alignment.centerLeft,
    //   end: Alignment.centerRight,
    //   stops: const [0.0, 0.29, 0.63, 1.0],
    //   colors: const [
    //     Color(0xFF5F3AFF),
    //     Color(0xFFFC5E9B),
    //     Color(0xFF5F3AFF),
    //     Color(0xFFFC5E9B),
    //   ],
    // );

    return Container(
      height: height * 0.25,
      width: width * 0.82,
      child: CarouselSlider(
        options: CarouselOptions(
          height: height * 0.20,
          viewportFraction: 0.83,
          enlargeCenterPage: true,
          autoPlay: false,
          // enable manual sliding by setting `enableInfiniteScroll` to true
          enableInfiniteScroll: true,
          // add swipe detection for manual control
          onPageChanged: (index, reason) {
            // Optionally handle page change
          },
          scrollPhysics:
              BouncingScrollPhysics(), // Allows sliding with a bounce effect
        ),
        items: plans.map((plan) {
          return Container(
            width: width * 0.65,
            padding: EdgeInsets.all(width * 0.02),
            decoration: BoxDecoration(
              color: Color(0xFF0B022C).withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.primary,
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // badge
                SvgPicture.asset(
                  plan['badge']!,
                ),
                SizedBox(height: height * 0.03),
                // title
                MyMarkoOneText(
                  text: plan['title']!,
                  color: AppColors.white,
                  fontSize: AppSizer.fontSize18,
                  fontWeight: FontWeight.w600,
                ),

                // subtitle

                // Spacer(),

                SizedBox(height: height * 0.01),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0),
                  child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0xff292143),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSubscriptionButton(
                            title: '1 Month',
                            index: 0,
                            width: width,
                            height: height,
                          ),
                          SizedBox(width: 1),
                          _buildSubscriptionButton(
                            title: '3 Months',
                            index: 1,
                            width: width,
                            height: height,
                          ),
                          SizedBox(width: 1),
                          _buildSubscriptionButton(
                            title: '6 Months',
                            index: 2,
                            width: width,
                            height: height,
                          ),
                        ],
                      )),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // Function to build each button
  Widget _buildSubscriptionButton(
      {required double width,
      required double height,
      required String title,
      required int index}) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          selectedIndex.value = index; // Update the selected index
        },
        child: Container(
          width: width * 0.19,
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: selectedIndex.value == index
                ? selectedGradient
                : unselectedGradient,
          ),
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: AppSizer.fontSize10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
