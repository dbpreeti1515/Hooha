// import 'package:animation_countdown/animation_countdown.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/dashboard/controllers/bottomNavigationBarController.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/modules/liked_by/controller/liked_by_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:lottie/lottie.dart';
import '../../../../../utils/constants/app_images.dart';
import '../../../../../utils/constants/app_colors.dart';
import '../../../utils/constants/enum.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final double payment;
  final String plan;
  final String origin;

  PaymentSuccessScreen(
      {super.key,
      required this.payment,
      required this.plan,
      required this.origin});

  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());
  final LikedByController likedByController = Get.put(LikedByController());
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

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
                  color: AppColors.white,
                ),
                const SizedBox(height: AppSizer.spaceBtwItems),
                MySFText(
                  text:
                      "$plan Plan Purchased successfully of S\$ ${payment.toString()}, Now you can enjoy the features of the plan.",
                  // text: "Your $plan Plan Purchased successfully!, Now you can enjoy the features of the plan.",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                  maxLines: 5,
                  color: AppColors.white,
                  // height: 1.5,
                  textAlign: TextAlign.center,
                ),
                // Buttons
                SizedBox(height: height * 0.2),
                CustomElevatedButton(
                    text: "Continue",
                    onPressed: () async {
                      if (origin == "profile") {
                        // Delete the existing controller
                        Get.delete<NavigationMenuController>();

                        // Wait for API calls to complete
                        await Future.wait({
                          currentUserController.getCurrentUser(),
                          homeController.fetchMatchedProfiles(),
                          likedByController.getLikedByUsers(),
                          likedByController.getFindsFriends(),
                        });

                        // Navigate to dashboard with home screen as preferred index
                        context
                            .go('${AppRoutes.DASHBOARD_VIEW}?preferredIndex=0');
                      } else if (origin == "hobbies") {
                        currentUserController.getCurrentUser();
                        context.go(AppRoutes.HOBBIES_SCREEN);
                      } else if (origin == "upload_photos") {
                        currentUserController.getCurrentUser();
                        context.go(AppRoutes.UPLOAD_PHOTOS_SCREEN,
                        extra:  {
                          "originBack": "paymentSuccess",
                        });
                      } else if (origin == "update_images") {
                        await Future.wait({
                          currentUserController.getCurrentUser(),
                          homeController.fetchMatchedProfiles(),
                          likedByController.getLikedByUsers(),
                          likedByController.getFindsFriends(),
                        });
                        context.go(AppRoutes.updateImagesScreen);
                      } else if (origin == PaymentSuccessOrigin.hobbies) {
                        await Future.wait({
                          currentUserController.getCurrentUser(),
                          homeController.fetchMatchedProfiles(),
                          likedByController.getLikedByUsers(),
                          likedByController.getFindsFriends(),
                        });

                        context.go(AppRoutes.UPDATE_HOBBIES_SCREEN);
                      }else if (origin == "update_bio") {
                        await Future.wait({
                          currentUserController.getCurrentUser(),
                          homeController.fetchMatchedProfiles(),
                          likedByController.getLikedByUsers(),
                          likedByController.getFindsFriends(),
                        });

                        context.go(AppRoutes.UPDATE_BIO_SCREEN);
                      }else if (origin == PaymentSuccessOrigin.home) {
                        // Delete the existing controller

                        Get.delete<NavigationMenuController>();

                        // Wait for API calls to complete
                        await Future.wait({
                          currentUserController.getCurrentUser(),
                          homeController.fetchMatchedProfiles(),
                          likedByController.getLikedByUsers(),
                          likedByController.getFindsFriends(),
                        });


                        // Navigate to dashboard with home screen as preferred index
                        context
                            .go('${AppRoutes.DASHBOARD_VIEW}?preferredIndex=0');
                      }
                    })
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// class Test extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Animation Countdown Demo")),
//       body: Center(
//         child: AnimationCountdown(
//           colonTextStyle: TextStyle(color: AppColors.white),
//           duration: const Duration(minutes: 5, seconds: 30),
//           spacing: 5,
//           width: 60,
//           height: 60,
//           borderRadius: BorderRadius.circular(10),
//           textStyle: const TextStyle(
//             fontSize: 25,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//           minuteBoxColor: Colors.green,
//           secondBoxColor: Colors.green,
//           onFinish: () {
//             debugPrint("⏱️ Timer Finished!");
//           },
//         ),
//       ),
//     );
//   }
// }
