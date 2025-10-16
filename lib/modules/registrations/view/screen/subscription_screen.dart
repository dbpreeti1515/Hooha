import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart'; 
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/inapp_purchase/controller/in_app_purchase_controller.dart';
import 'package:hooha/modules/registrations/controller/subscription_screen_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_text.dart';
import 'package:hooha/utils/utils.dart'; 

// ignore: must_be_immutable
class SubscriptionScreen extends StatefulWidget {
  final String origin;
  SubscriptionScreen({super.key, required this.origin});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final SubscriptionScreenController controller =
      Get.put(SubscriptionScreenController());

  final AppStatusController appStatusController = Get.find();

  late InAppPurchaseController inAppPurchaseController; 

  final RxDouble selectedSliderValue = 15.0.obs;

  final RxString planType = "Free Plan - Try it Out!".obs;

  // Initial selected index
  RxInt selectedIndex = 1.obs;

  @override
  void initState() {
    super.initState();
    inAppPurchaseController = InAppPurchaseController(context);
  }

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

    var appStatus = appStatusController.appStatus.value?.data?.appStatus;

    return Scaffold(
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
                subscribeCard(width, height, context, controller, appStatus),
              ],
            ),
          ),
        ),
      ]),
    ));
  }

  Widget subscribeCard(double width, double height, BuildContext context,
      SubscriptionScreenController controller, bool? appStatus) {
    return Obx(() {
      final plans = controller.plans;
      if (plans.isEmpty) {
        return SizedBox(
            height: height * 0.9,
            child: const Center(child: CircularProgressIndicator()));
      }

      final selectedPlan = plans[controller.selectedPlanIndex.value];

      return Stack(
        children: [
          Container(
            width: width,
            height: height * 0.9,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.subscription_card_bg),
                fit: BoxFit.fill,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Positioned(
            top: AppSizer.vertical30,
            left: AppSizer.width * 0.085,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyMarkoOneText(
                  text: "Unlock More \nMagic ✨",
                  fontSize: AppSizer.fontSize22,
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: AppSizer.vertical5),

                // ✅ carousel
                corosoulSlider(width, height, controller),
                SizedBox(height: AppSizer.vertical10),

                gradientButton(context,
                    text: "Choose this plan",
                    planName: selectedPlan.planName ?? '',
                    price: double.parse(selectedPlan
                            .planDurations![controller.selectedDurations[
                                    controller.selectedPlanIndex.value] ??
                                0]
                            .price ??
                        '0'),
                    duration: int.parse(selectedPlan
                            .planDurations![controller.selectedDurations[
                                    controller.selectedPlanIndex.value] ??
                                0]
                            .duration ??
                        '0'),
                    planId: selectedPlan.id ?? ''),

                SizedBox(height: AppSizer.vertical15),

                // ✅ dynamic feature cards
                ...selectedPlan.features!.asMap().entries.map((entry) {
                  final index = entry.key;
                  final f = entry.value;

                  // Skip index 0 if appStatus is true
                  if (appStatus == true && index == 0) {
                    return SizedBox.shrink();
                  }

                  final parts = f.split(":");
                  var title = parts[0].trim();
                  final value = parts.length > 1 ? parts[1].trim() : "";

                  // Change text for index 4 if appStatus is true
                  if (appStatus == true && index == 4) {
                    title = "See number of request";
                  }

                  final icon = FeatureUtils.getFeatureIcon(title);
                  return featureCard(title, value, icon);
                }),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget gradientButton(BuildContext context,
      {required String text,
      required String planName,
      required double price,
      required int duration,
      required String planId}) {
    final width = AppSizer.width;

    final isBasicPlan = planName.toLowerCase() == 'basic';

    return Stack(
      children: [
        GestureDetector(
          onTap: isBasicPlan
              ? () {
                  Fluttertoast.showToast(
                      msg:
                          'Basic Plan is a default plan, upgrade to a paid plan',
                      timeInSecForIosWeb: 3);
                }
              : () {
                  log("plan details, ${planName} ${price} ${duration} ${planId}");

                  String durationString;
                  if (duration == 1) {
                    durationString = "1 month";
                  } else {
                    durationString = "$duration months";
                  }

                  inAppPurchaseController.handleIOSPayment(
                      planName: planName,
                      //  transactionId: transactionId,
                      planId: planId,
                      amount: price,
                      duration: durationString,
                      currency: "SGD",
                      //   couponCode: ,
                      //  paymentStatus: "",
                      origin: widget.origin);

                  // context.push(AppRoutes.CHECKOUT_SCREEN, extra: {
                  //   "planName": planName,
                  //   "price": price,
                  //   "duration": duration,
                  //   "planId": planId,
                  //   "origin": origin,
                  // });
                },

          // child: Column(
          //   children: [
          child: Container(
            width: width * 0.75,
            height: width * 0.14,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.chatPink,
                  AppColors.buttonPrimary,
                  AppColors.chatPink,
                  AppColors.buttonPrimary,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.primary, width: .5),
            ),
            child: Center(
              child: MySFText(
                text: text,
                color: AppColors.white,
                fontWeight: FontWeight.w500,
                fontSize: AppSizer.fontSize20,
              ),
            ),
          ),
          //  child:  Image.asset(AppImages.chooseThePlanButton,
          //       width: width * 0.77, height: height * 0.09),
          //   ],
          // )
        ),
      ],
    );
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

  Widget corosoulSlider(
      double width, double height, SubscriptionScreenController controller) {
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
            onPageChanged: (index, reason) {
              controller.selectedPlanIndex.value = index;
            },
          ),
          items: plans.asMap().entries.map((entry) {
            final planIndex = entry.key;
            final plan = entry.value;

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

                  SizedBox(height: height * 0.01),

                  plan.planName == 'Basic'
                      ? SizedBox.shrink()
                      : MyMarkoOneText(
                          text:
                              "Price : ${controller.getSelectedPrice(planIndex)}",
                          color: AppColors.white,
                          fontSize: AppSizer.fontSize18,
                          fontWeight: FontWeight.w600,
                        ),

                  SizedBox(height: height * 0.015),

                  // dynamic duration buttons
                  plan.planName == 'Basic'
                      ? Column(
                          children: [
                            SizedBox(height: height * 0.015),
                            Center(
                              child: MyMarkoOneText(
                                text: "Free Plan - Try it Out!",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: AppSizer.fontSize20,
                                fontWeight: FontWeight.bold,
                                maxLines: 2,
                              ),
                            ),
                          ],
                        )
                      : Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xff292143),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: plan.planDurations!
                                .asMap()
                                .entries
                                .map((dEntry) {
                              final durationIndex = dEntry.key;
                              final duration = dEntry.value;
                              String durationString;
                              if (duration.duration == 1) {
                                durationString = "1 month";
                              } else {
                                durationString = "${duration.duration} months";
                              }

                              return Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  child: _buildSubscriptionButton(
                                    width: width,
                                    height: height,
                                    title: durationString,
                                    planIndex: planIndex,
                                    durationIndex: durationIndex,
                                    controller: controller,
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

  Widget _buildSubscriptionButton({
    required double width,
    required double height,
    required String title,
    required int planIndex,
    required int durationIndex,
    required SubscriptionScreenController controller,
  }) {
    return Obx(
      () {
        final isSelected =
            controller.selectedDurations[planIndex] == durationIndex;

        return GestureDetector(
          onTap: () {
            controller.changeDuration(planIndex, durationIndex);
          },
          child: Container(
            width: width * 0.19,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: isSelected ? selectedGradient : unselectedGradient,
            ),
            child: MySFText(
              text: title,
              color: AppColors.white,
              fontSize: AppSizer.fontSize10,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }
}
