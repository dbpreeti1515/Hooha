import 'dart:developer';

import 'package:get/get.dart';
import 'package:hooha/forDeployment/app_controller/app_status_model.dart';
import 'package:hooha/forDeployment/app_controller/app_status_repository.dart';

class AppStatusController extends GetxController {
  final AppStatusRepository appStatusRepository = AppStatusRepository();
  // var isFriendFinder = false.obs;

  var appStatus = Rxn<AppStatusModel>();

  @override
  void onInit() {
    super.onInit();
     appStatus.value = AppStatusModel(data: Data(appStatus: false));
    // ------- GAP ------------
    // getAppStatus();
  }

  Future<void> getAppStatus() async {
    try {
      final response = await appStatusRepository.getAppStatus();
      appStatus.value = AppStatusModel.fromJson(response);

      print("<<<<<---App Status---->>>>${appStatus.value?.data?.appStatus}");
      log("<<<<<---App Status---->>>>${appStatus.value?.data?.appStatus}");
    } catch (e) {
      print(e);
    }
  }
}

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
//
// enum PurchasePlanStatus {
//   completed,
//   pending,
//   failed,
// }
