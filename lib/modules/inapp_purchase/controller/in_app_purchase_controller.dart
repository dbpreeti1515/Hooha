import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/stripe/repository/stripe_repository.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';

class InAppPurchaseController extends GetxController {
  final InAppPurchase _iap = InAppPurchase.instance;
  final StripeRepository stripeRepository = StripeRepository();

  RxBool isLoading = false.obs;
  List<ProductDetails> products = [];
  bool available = false;

  BuildContext context;
  InAppPurchaseController(this.context);

  /// ==========================
  /// PRODUCT IDs (iOS)
  /// ==========================
  final Set<String> _iOSProductIds = {
    'platinumPlan',
    'platinumPlan3Month',
    'platinumPlan6Month',
    'goldPlan1month',
    'goldPlan3month',
    'goldPlan6month',
    'plusPlan1month',
    'plusPlan3month',
    'plusPlan6month',
  };

    final Set<String> _iOSConsumableIds = {
    'boostProfile',
    'cakeGift',
    'burgerGift',
    'coffeeGift',
    'watermelonGift',
    'uniqueKey',
    'superGift2',
    'superGift3',
    'superGift6',
    'cameraGift',
  };

  final Set<String> _subscriptionIds = {
    'gold_plan',
    'platinum_plan',
    'plus_plan',
  };

  @override
  void onInit() {
    super.onInit();
    _initializeStore();
    _listenToPurchaseUpdates();
  }

  /// ✅ Initialize Store for Android/iOS
  Future<void> _initializeStore() async {
    try {
      isLoading.value = true;
      available = await _iap.isAvailable();

      if (!available) {
        Fluttertoast.showToast(
          msg: '❌ Store unavailable — In-App Purchases not available on this device.',
        );
        log("Store unavailable");
        isLoading.value = false;
        return;
      }

      final ids = Platform.isIOS ? {..._iOSProductIds, ..._iOSConsumableIds} : _subscriptionIds;
      final response = await _iap.queryProductDetails(ids);

      log("📦 Products fetched: ${response.productDetails.map((e) => e.id).toList()}");

      if (response.error != null) {
        Fluttertoast.showToast(
          msg: '⚠️ Error fetching products: ${response.error!.message}',
        );
        log("Error fetching products: ${response.error!.message}");
        isLoading.value = false;
        return;
      }

      products = response.productDetails;
      log("✅ Fetched ${products.length} products from ${Platform.isIOS ? 'App Store' : 'Play Store'}");
    } catch (e) {
      log("Error initializing store: $e");
      Fluttertoast.showToast(msg: 'Error initializing store: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// ✅ Listen for purchases (both Android + iOS)
  void _listenToPurchaseUpdates() {
    _iap.purchaseStream.listen((purchases) async {
      for (var purchase in purchases) {
        await _handlePurchaseUpdate(purchase);
      }
    });
  }

  /// ✅ Handle different purchase states
  Future<void> _handlePurchaseUpdate(PurchaseDetails purchase) async {
    switch (purchase.status) {
      case PurchaseStatus.pending:
        log("⏳ Purchase pending: ${purchase.productID}");
        break;
      case PurchaseStatus.purchased:
      case PurchaseStatus.restored:
        log("✅ Purchase successful: ${purchase.productID}");
        await _verifyAndCompletePurchase(purchase);
        break;
      case PurchaseStatus.error:
        _handlePurchaseError(purchase);
        break;
      default:
        break;
    }
  }

  /// ✅ Verify and Complete Purchase
  Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase,
      {String? planName,
      String? duration,
      double? amount,
      String? planId,
      String? origin}) async {
    try {
      await _iap.completePurchase(purchase);
      log("Purchase complete: ${purchase.purchaseID}");

      String status = purchase.status.name;
      String purchaseStatus = '';

      log("in app purchase status : ${purchase.status.name}");

      if (status == "purchased" || status == "restored") {
        log("in app purchase status purchased or restored");
        purchaseStatus = PurchasePlanStatus.completed.name;
        await purchasePlan(
          "${purchase.purchaseID}_${DateTime.now().toString()}",
          duration ?? '',
          "",
          planId ?? '',
          amount ?? 0.0,
          "SGD",
          purchaseStatus,
        );
        if (context.mounted) {
          log("in app purchase status - context is mounted");
          context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
            "payment": amount, // need to be fixed later
            "plan": planName,
            "origin": origin,
          });
        }
      } else if (status == "canceled") {
        purchaseStatus = PurchasePlanStatus.failed.name;
      } else if (status == "pending") {
        purchaseStatus = PurchasePlanStatus.pending.name;
      } else if (status == "error") {
        purchaseStatus = PurchasePlanStatus.failed.name;
      }

      Fluttertoast.showToast(
        msg: '✅ Purchase Complete! Subscription activated successfully.',
        backgroundColor: Colors.green,
      );
    } catch (e) {
      log('Error completing purchase: $e');

//       Fluttertoast.showToast(
//         msg: '⚠️ Error verifying purchase. Please contact support.',
//         backgroundColor: Colors.red,
//       );
    }
  }

  /// ✅ Handle Purchase Errors
  void _handlePurchaseError(PurchaseDetails purchase) {
    log("❌ Error: ${purchase.error}");
    Fluttertoast.showToast(
      msg: 'Payment Failed — ${purchase.error?.message ?? "Unknown error"}',
      backgroundColor: Colors.red,
    );
  }

  /// ✅ Start Purchase Flow for given product ID
  Future<void> _buyProduct(String productId,
      {String? planName,
      String? duration,
      double? amount,
      String? planId,
      String? origin}) async {
    try {
      final product = products.firstWhere(
        (p) => p.id == productId,
        orElse: () => throw Exception("Product not found: $productId"),
      );

      PurchaseParam purchaseParam;

      if (Platform.isAndroid && duration != null) {
        // --- START ANDROID SUBSCRIPTION LOGIC ---
        print('product ${product} and duration ${duration}');
        final offerDetails = _getAndroidOfferDetails(product, duration);

        if (offerDetails == null) {
          throw Exception(
              "Subscription offer not found for duration: $duration");
        }

        // Create the Android-specific purchase parameter with the offerToken
        purchaseParam = GooglePlayPurchaseParam(
          productDetails: product,
          // This is the crucial part that specifies the duration/offer!
          offerToken: offerDetails.offerIdToken,
        );
        // --- END ANDROID SUBSCRIPTION LOGIC ---
      } else {
        // This path is for iOS or Non-Subscription products on Android (if you had any)
        purchaseParam = PurchaseParam(productDetails: product);

        await _iap.buyNonConsumable(purchaseParam: purchaseParam);

        // --- old code for ios : recheck it ---
        print("Purchase successful for product: $productId");
        _iap.purchaseStream.listen((purchases) async {
          for (var purchase in purchases) {
            // Handle pending purchase: Complete it first before proceeding with the new one
            if (purchase.productID == productId &&
                purchase.status == PurchaseStatus.pending) {
              print("Pending purchase detected for product: $productId. Completing purchase.");
              await _iap.completePurchase(purchase);
            }

            // Handle successful purchase
            // if (
            // purchase.productID == productId &&
            //     purchase.status == PurchaseStatus.purchased) {
            print("Purchase successful for product: $productId");

            // Complete the successful purchase
            await _iap.completePurchase(purchase);

            log("plan id 3333 : $planId");
            // update it to backend
            _verifyAndCompletePurchase(purchase,
                planName: planName,
                duration: duration,
                amount: amount,
                planId: planId,
                origin: origin);
          }
          // }
        });
      }
    } catch (e) {
      log('Error buying product: $e');
      Fluttertoast.showToast(msg: 'Error starting purchase: $e');
    }
  }

  /// ✅ Main Entry for Payments (from UI)
  Future<void> handlePayment({
    required String planName,
    required String duration,
    required String planId,
    required double amount,
    String? origin,
  }) async {
    try {
      context.loaderOverlay.show();
      if (!available) await _initializeStore();

      final productId = Platform.isIOS
          ? _getIOSProductId(planName, duration)
          : _getAndroidProductId(planName, duration);

      if (productId.isEmpty) throw Exception("Invalid plan or duration");

      log("🪙 Initiating payment for product ID: $productId");
      await _buyProduct(productId,
          planName: planName,
          duration: duration,
          amount: amount,
          planId: planId,
          origin: origin);
    } catch (e) {
      log('Payment Error: $e');
      Fluttertoast.showToast(
        msg: 'Payment Failed. Please try again.',
        backgroundColor: Colors.red,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  /// ✅ iOS Product Mapping
  String _getIOSProductId(String planName, String duration) {
    planName = planName.toLowerCase();
    duration = duration.toLowerCase();
    if (planName.contains('platinum')) {
      if (duration.contains('1')) return 'platinumPlan';
      if (duration.contains('3')) return 'platinumPlan3Month';
      if (duration.contains('6')) return 'platinumPlan6Month';
    } else if (planName.contains('gold')) {
      if (duration.contains('1')) return 'goldPlan1month';
      if (duration.contains('3')) return 'goldPlan3month';
      if (duration.contains('6')) return 'goldPlan6month';
    } else if (planName.contains('plus')) {
      if (duration.contains('1')) return 'plusPlan1month';
      if (duration.contains('3')) return 'plusPlan3month';
      if (duration.contains('6')) return 'plusPlan6month';
    }
    return '';
  }

  /// ✅ Android Product Mapping
  // String _getAndroidProductId(String planName, String duration) {
  //   planName = planName.toLowerCase();
  //   duration = duration.toLowerCase();
  //   if (planName.contains('platinum')) {
  //     if (duration.contains('1')) return 'platinum-plan001';
  //     if (duration.contains('3')) return 'platinum-plan03';
  //     if (duration.contains('6')) return 'platinum-plan6';
  //   } else if (planName.contains('gold')) {
  //     if (duration.contains('1')) return 'gold-plan01';
  //     if (duration.contains('3')) return 'gold-plan03';
  //     if (duration.contains('6')) return 'gold-plan6';
  //   } else if (planName.contains('plus')) {
  //     if (duration.contains('1')) return 'plus-plan01';
  //     if (duration.contains('3')) return 'plus-plan03';
  //     if (duration.contains('6')) return 'plus-plan06';
  //   }
  //   return '';
  // }
  String _getAndroidProductId(String planName, String duration) {
    planName = planName.toLowerCase();

    if (planName.contains('platinum')) {
      return 'platinum_plan';
    } else if (planName.contains('gold')) {
      return 'gold_plan';
    } else if (planName.contains('plus')) {
      return 'plus_plan';
    }
    return '';
  }

  /// ✅ Call backend API after purchase
  Future<void> purchasePlan(
    String transactionId,
    String duration,
    String couponCode,
    String planId,
    double amount,
    String currency,
    String paymentStatus,
  ) async {
    log('Sending purchase to backend for plan: $planId');
    try {
      final body = {
        "transactionId": transactionId,
        "planId": planId,
        "amount": amount,
        "duration": duration,
        "currency": currency,
        "paymentStatus": paymentStatus,
        "couponCode": couponCode,
      };

      log("Backend body: $body");
      await stripeRepository.purchasePlan(body);
      Fluttertoast.showToast(msg: "🎉 Plan activated successfully!");
    } catch (e) {
      log("Error in purchasePlan: $e");
      Fluttertoast.showToast(msg: "Backend Error: $e");
    }
  }

  // Helper function to map duration string (e.g., '1 month') to the
// ISO 8601 period format used by Google Play Billing (e.g., 'P1M').
  String _mapDurationToPlayBillingPeriod(String duration) {
    duration = duration.toLowerCase();
    if (duration.contains('1')) return 'P1M'; // 1 month period
    if (duration.contains('3')) return 'P3M'; // 3 month period
    if (duration.contains('6')) return 'P6M'; // 6 month period
    // You may need to adjust these to match your Play Console base plan periods
    // P1M = 1 Month, P3M = 3 Months, P6M = 6 Months, P1Y = 1 Year
    return '';
  }

// ✅ Find the specific Android Offer based on Duration
  SubscriptionOfferDetailsWrapper? _getAndroidOfferDetails(
      ProductDetails product, String duration) {
    if (Platform.isIOS) return null; // Only for Android

    final desiredPeriod = _mapDurationToPlayBillingPeriod(duration);
    if (desiredPeriod.isEmpty) return null;

    // Cast the generic ProductDetails to the Android-specific type
    if (product is GooglePlayProductDetails) {
      final offers = product.productDetails.subscriptionOfferDetails;
      if (offers == null || offers.isEmpty) return null;

      for (final offer in offers) {
        // Assuming you only have one pricing phase per Base Plan/Offer for simplicity
        final pricingPhase = offer.pricingPhases.first;

        // Check if the base plan's billing period matches the desired duration
        if (pricingPhase.billingPeriod == desiredPeriod) {
          // You might have multiple offers per base plan (e.g., with trials).
          // This logic assumes you want the standard price offer which should
          // align with your Base Plan ID structure in Play Console.
          // For a simple subscription (Base Plan = Offer), this often works.
          return offer;
        }
      }
    }
    log("❌ Could not find an Android offer for period: $desiredPeriod");
    return null;
  }
}

enum PurchasePlanStatus { completed, pending, failed }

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
