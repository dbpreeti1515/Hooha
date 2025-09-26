import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/dashboard/controllers/bottomNavigationBarController.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart'; 
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:lottie/lottie.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_colors.dart';


class PaymentSuccessScreen extends StatelessWidget {
  final double payment;
  final String plan;
  PaymentSuccessScreen({super.key, required this.payment, required this.plan});

  final CurrentUserController currentUserController = Get.find<CurrentUserController>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    Future.delayed(Duration(seconds: 5), () {
      Get.delete<NavigationMenuController>();
      currentUserController.getCurrentUser();
      context.go(AppRoutes.DASHBOARD_VIEW);
    });

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.09),
            child: Column(
              children: [
                SizedBox(height: height * 0.136),
                // Image
                Lottie.asset(AppImages.paymentSuccessAnimation),
                // Title & Subtitle
                MySFText(
                  text: "Payment Successful",
                  fontSize: width * 0.058,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSizer.spaceBtwItems),
                MySFText(
                  text:
                      "$plan Plan Purchased successfully of S\$ ${payment.toString()}, Now you can enjoy the features of the plan.",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w500,
                  maxLines: 5,
                  color: AppColors.black,
                  // height: 1.5,
                  textAlign: TextAlign.center,
                ),
                // Buttons
                SizedBox(height: height * 0.2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



