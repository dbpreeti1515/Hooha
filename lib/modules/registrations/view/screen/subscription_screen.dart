import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/registrations/controller/subscription_screen_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_text.dart';
import 'package:hooha/utils/utils.dart';
import '../../../../routes/app_pages.dart';

// ignore: must_be_immutable
class SubscriptionScreen extends StatelessWidget {
  SubscriptionScreen({super.key});
  final SubscriptionScreenController controller =
      Get.put(SubscriptionScreenController());
  final RxDouble selectedSliderValue = 15.0.obs;
  final RxString planType = "Free Plan - Try it Out!".obs;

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
        // appBar: CommonAppBar(title: " ", showBack: false),
        body: SingleChildScrollView(
      child: Stack(children: [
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
                SizedBox(
                  height: width * .05,
                ),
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
      ]),
    ));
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
              corosoulSlider(width, height),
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

  Widget corosoulSlider(double width, double height) {
    return Obx(() {
      final plans = controller.subscriptionplan.value?.data ?? [];

      if (plans.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      return SizedBox(
        height: height * 0.25,
        width: width * 0.82,
        child: CarouselSlider(
          options: CarouselOptions(
            height: height * 0.20,
            viewportFraction: 0.83,
            enlargeCenterPage: true,
            autoPlay: false,
            enableInfiniteScroll: true,
            scrollPhysics: const BouncingScrollPhysics(),
          ),
          items: plans.map((plan) {
            return Container(
              width: width * 0.65,
              padding: EdgeInsets.all(width * 0.02),
              decoration: BoxDecoration(
                color: const Color(0xFF0B022C).withAlpha((0.5 * 255).round()),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MembershipUtils.getMembershipIcon(plan.planName.toString()),
                  SizedBox(height: height * 0.015),
                  MyMarkoOneText(
                    text: "${plan.planName ?? ""} "
                        "${plan.planDurations?.isNotEmpty == true ? "- ${plan.planDurations!.first.price}${plan.planDurations!.first.currency}/mo" : ""}",
                    color: AppColors.white,
                    fontSize: AppSizer.fontSize18,
                    fontWeight: FontWeight.w600,
                  ),

                  SizedBox(height: height * 0.01),

                  // dynamic duration buttons
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color(0xff292143),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:
                          plan.planDurations!.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final duration = entry.value;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: _buildSubscriptionButton(
                              title: "${duration.duration} Months",
                              index: idx,
                              width: width,
                              height: height,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      );
    });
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
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: selectedIndex.value == index
                ? selectedGradient
                : unselectedGradient,
          ),
          child: MySFText(
            text: title,
            color: AppColors.white,
            fontSize: AppSizer.fontSize10,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
