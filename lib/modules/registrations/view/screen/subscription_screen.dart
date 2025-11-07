import 'dart:developer';
import 'dart:io';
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
import 'package:lottie/lottie.dart';

// ignore: must_be_immutable
class SubscriptionScreen extends StatefulWidget {
  final String origin;
  const SubscriptionScreen({super.key, required this.origin});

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
      body: Obx(() {
        if (inAppPurchaseController.isPurchasing.value) {
          return Center(
            child: Lottie.asset(
              "assets/lottie/wave_loader.json",
              height: height * 0.1,
            ),
          );
        }
        return SingleChildScrollView(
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
                    subscribeCard(
                        width, height, context, controller, appStatus),
                  ],
                ),
              ),
            ),
          ]),
        );
      }),
    );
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

                corosoulSlider(width, height, controller),
                SizedBox(height: AppSizer.vertical10),

                Padding(
                  padding: EdgeInsets.only(left: width * 0.045),
                  child: SizedBox(
                    width: width * 0.9,
                    child: gradientButton(context,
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
                  ),
                ),

// H64YHA4NAY67H3AAFE
// A36HLT7KRLF3AYLR7P
// YLA67AX6MRHEP3XKN6
// Y4EJFE8X77J4XNHLNL
// 7P4A8TKA8K4FYEF8MN
// 77RFKM763KJELLRPWW
// 8NWXJR8NELWELNTJ6P
// X7746X7HAWHRHT6PWR
// HLMK388A4EH3MFHMPM
// KJEXAJMTXFRLR4L4TR

                if (Platform.isIOS) ...[
                  SizedBox(
                    // color: Colors.amber,
                    width: width * 0.85,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () async {
                            final inAppController =
                                Get.put(InAppPurchaseController(context));
                            await inAppController.showRedeemCodeSheet();
                          },
                          child: Text("Redeem Offer Code",
                              style: TextStyle(color: Colors.blueAccent)),
                        ),
                      ],
                    ),
                  ),
                ],

                // SizedBox(height: AppSizer.vertical15),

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

                  // String durationString;
                  // if (duration == 1) {
                  //   durationString = "1 month";
                  // } else {
                  //   durationString = "$duration months";
                  // }

                  inAppPurchaseController.handlePayment(
                      planName: planName,
                      planId: planId,
                      amount: price,
                      duration: duration.toString(),
                      origin: widget.origin);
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

///
// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:in_app_purchase/in_app_purchase.dart';
// import 'package:hooha/stripe/repository/stripe_repository.dart';
//
// import '../../../routes/app_pages.dart';
// import '../../../stripe/controller/stripe_controller.dart';
// import '../../../stripe/repository/stripe_repository.dart';
//
// class InAppPurchaseController extends GetxController {
//   final InAppPurchase _iap = InAppPurchase.instance;
//   final StripeRepository stripeRepository = StripeRepository();
//
//   RxBool isLoading = false.obs;
//   List<ProductDetails> products = [];
//
//   /// ✅ App Store Product IDs
//   final Set<String> _kProductIds = {
//     'platinumPlan',
//     'platinumPlan3Month',
//     'platinumPlan6Month',
//     'goldPlan1month',
//     'goldPlan3month',
//     'goldPlan6month',
//     'plusPlan1month',
//     'plusPlan3month',
//     'plusPlan6month',
//   };
//
//    /// ✅ Android Product IDs (Play Console)
//   final Set<String> _androidProductIds = {
//     'gold-plan01',
//     'gold-plan03',
//     'gold-plan06',
//     'platinum-plan001',
//     'platinum-plan03',
//     'platinum-plan6',
//     'plus-plan01',
//     'plus-plan03',
//     'plus-plan06',
//   };
//
//   bool available = false;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _initializeStore();
//     _listenToPurchaseUpdates();
//   }
//
//   // ✅ Initialize Store
//   Future<void> _initializeStore() async {
//     isLoading.value = true;
//     available = await _iap.isAvailable();
//     if (!available) {
//       isLoading.value = false;
//       Fluttertoast.showToast(
//         msg:
//             'Store Unavailable — In-App Purchases not available on this device.',
//       );
//       log("Store Unavailable — In-App Purchases not available on this device.");
//       return;
//     }
//
//     final response = await _iap.queryProductDetails(_kProductIds);
//     if (response.error != null) {
//       isLoading.value = false;
//       Fluttertoast.showToast(
//         msg: 'Error fetching products: ${response.error!.message}',
//       );
//       log("Error fetching products: ${response.error!.message}");
//       return;
//     }
//
//     products = response.productDetails;
//     log("Fetched ${products.length} products from App Store");
//     isLoading.value = false;
//   }
//
//   // ✅ Listen to Purchase Updates
//   void _listenToPurchaseUpdates() {
//     _iap.purchaseStream.listen((purchases) async {
//       for (var purchase in purchases) {
//         await _handlePurchaseUpdate(purchase);
//       }
//     });
//   }
//
//   // ✅ Handle Purchase Status
//   Future<void> _handlePurchaseUpdate(PurchaseDetails purchase) async {
//     switch (purchase.status) {
//       case PurchaseStatus.pending:
//         log("Purchase pending: ${purchase.productID}");
//         break;
//       case PurchaseStatus.purchased:
//       case PurchaseStatus.restored:
//         log("Purchase success: ${purchase.productID}");
//         await _verifyAndCompletePurchase(purchase);
//         break;
//       case PurchaseStatus.error:
//         _handlePurchaseError(purchase);
//         break;
//       default:
//         break;
//     }
//   }
//
//   // ✅ Verify and Complete Purchase
//   Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase,
//       {BuildContext? context,
//       String? planName,
//       String? duration,
//       double? amount,
//       String? planId,
//       String? origin}) async {
//     try {
//
//       await _iap.completePurchase(purchase);
//
//       log("Purchase complete: ${purchase.purchaseID}");
//
//       log("plan id 222222 : $planId");
//
//       String status = purchase.status.name;
//       String purchaseStatus = '';
//
//       log("inm apop status : ${purchase.status.name}");
//
//
//
//       if (status == "purchased" || status == "restored") {
//         purchaseStatus = PurchasePlanStatus.completed.name;
//         await purchasePlan(
//           "${purchase.purchaseID}_${DateTime.now().toString()}" ?? '',
//           duration ?? '',
//           "",
//           planId ?? '',
//           amount ?? 0.0,
//           "SGD",
//           "completed",
//         );
//         // context?.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
//         //   "payment": amount,  // need to be fixed later
//         //   "plan": planName,
//         //   "origin": origin,
//         // });
//         // Navigator.of(context!).pushNamed(AppRoutes.PAYMENT_SUCCESS_SCREEN, arguments: {
//         //   "payment": amount,  // need to be fixed later
//         //   "plan": planName,
//         //   "origin": origin,
//         // });
//       } else if (status == "canceled") {
//         purchaseStatus = PurchasePlanStatus.failed.name;
//       } else if (status == "pending") {
//         purchaseStatus = PurchasePlanStatus.pending.name;
//       } else if (status == "error") {
//         purchaseStatus = PurchasePlanStatus.failed.name;
//       }
//
//       Fluttertoast.showToast(
//         msg: '✅ Purchase Complete! Subscription activated successfully.',
//         backgroundColor: Colors.green,
//         textColor: Colors.white,
//       );
//     } catch (e) {
//       log('Error completing purchase: $e');
//       Fluttertoast.showToast(
//         msg: '⚠️ Error verifying purchase. Please contact support.',
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//     }
//   }
//
//   // ✅ Handle Purchase Errors
//   void _handlePurchaseError(PurchaseDetails purchase) {
//     log("Error: ${purchase.error}");
//     Fluttertoast.showToast(
//       msg: 'Payment Failed — ${purchase.error?.message ?? "Unknown error"}',
//       backgroundColor: Colors.red,
//       textColor: Colors.white,
//     );
//   }
//
//   // ✅ Start purchase flow for product ID
//   Future<void> buyAppleProduct(String productId,
//       {String? planName,
//       String? duration,
//       double? amount,
//       String? planId,
//       String? origin}) async {
//     final product = products.firstWhere(
//       (p) => p.id == productId,
//       orElse: () => throw Exception("Product not found: $productId"),
//     );
//     final purchaseParam = PurchaseParam(productDetails: product);
//     await _iap.buyNonConsumable(purchaseParam: purchaseParam);
//     _iap.purchaseStream.listen((purchases) async {
//       for (var purchase in purchases) {
//         // Handle pending purchase: Complete it first before proceeding with the new one
//         if (purchase.productID == productId &&
//             purchase.status == PurchaseStatus.pending) {
//           print(
//               "Pending purchase detected for product: $productId. Completing purchase.");
//           await _iap.completePurchase(purchase);
//         }
//
//         // Handle successful purchase
//         // if (
//         // purchase.productID == productId &&
//         //     purchase.status == PurchaseStatus.purchased) {
//         print("Purchase successful for product: $productId");
//
//         // Complete the successful purchase
//         await _iap.completePurchase(purchase);
//
//         log("plan id 3333 : $planId");
//         // update it to backend
//         _verifyAndCompletePurchase(purchase,
//             planName: planName,
//             duration: duration,
//             amount: amount,
//             planId: planId,
//         origin: origin);
//       }
//       // }
//     });
//   }
//
//   // ✅ Main entry from UI (e.g., when user taps a plan)
//   Future<void> handleIOSPayment(
//       {String? planName,
//       // String? transactionId,
//       String? planId,
//       double? amount,
//       String? duration,
//       String? currency,
//
//       //String? paymentStatus,
//       // String? couponCode,
//       String? origin}) async {
//     try {
//       isLoading.value = true;
//       if (!available) await _initializeStore();
//
//       String productId = _getProductIdFromPlan(planName!, duration!);
//       print('product id is ${productId}');
//       if (productId.isEmpty) throw Exception("Invalid plan name or duration");
//
//       await buyAppleProduct(productId,
//           planName: planName,
//           duration: duration,
//           amount: amount,
//           planId: planId,
//       origin: origin);
//     } catch (e) {
//       log('Payment Error: $e');
//       Fluttertoast.showToast(
//         msg: 'Payment Failed. Please try again.',
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   // ✅ Map Plan Name + Duration → Product ID
//   String _getProductIdFromPlan(String planName, String duration) {
//     planName = planName.toLowerCase();
//     duration = duration.toLowerCase();
//
//     if (planName.contains('platinum')) {
//       if (duration.contains('1')) return 'platinumPlan';
//       if (duration.contains('3')) return 'platinumPlan3Month';
//       if (duration.contains('6')) return 'platinumPlan6Month';
//     } else if (planName.contains('gold')) {
//       if (duration.contains('1')) return 'goldPlan1month';
//       if (duration.contains('3')) return 'goldPlan3month';
//       if (duration.contains('6')) return 'goldPlan6month';
//     } else if (planName.contains('plus')) {
//       if (duration.contains('1')) return 'plusPlan1month';
//       if (duration.contains('3')) return 'plusPlan3month';
//       if (duration.contains('6')) return 'plusPlan6month';
//     }
//     return '';
//   }
//
//   // Android product ids
//    /// ✅ Android Product ID Mapping
//   String _getAndroidProductId(String plan, int duration) {
//     plan = plan.toLowerCase();
//     if (plan.contains('platinum')) {
//       if (duration == 1) return 'platinum-plan001';
//       if (duration == 3) return 'platinum-plan03';
//       if (duration == 6) return 'platinum-plan6';
//     } else if (plan.contains('gold')) {
//       if (duration == 1) return 'gold-plan01';
//       if (duration == 3) return 'gold-plan03';
//       if (duration == 6) return 'gold-plan06';
//     } else if (plan.contains('plus')) {
//       if (duration == 1) return 'plus-plan01';
//       if (duration == 3) return 'plus-plan03';
//       if (duration == 6) return 'plus-plan06';
//     }
//     return '';
//   }
//
//
//   // ✅ Call backend API after purchase
//   Future<void> purchasePlan(
//     String transactionId,
//     String duration,
//     String couponCode,
//     String planId,
//     double amount,
//     String currency,
//     String paymentStatus,
//   ) async {
//     log('Processing backend purchase for $planId');
//     try {
//       final body = {
//         "transactionId": transactionId,
//         "planId": planId,
//         "amount": amount,
//         "duration": duration,
//         "currency": currency,
//         "paymentStatus": paymentStatus,
//         "couponCode": couponCode,
//       };
//
//       log("body : $body");
//
//       // TODO: Call your backend API here
//       await stripeRepository.purchasePlan(body);
//
//       Fluttertoast.showToast(msg: "Plan activated successfully!");
//     } catch (e) {
//       log("Error in purchasePlan: $e");
//     }
//   }
// }
