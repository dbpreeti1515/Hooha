import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/inapp_purchase/repository/in_app_purchase_repository.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';

import '../../../utils/components/dialogue/alert_dialogue.dart';
import '../../../utils/constants/app_images.dart';

class InAppPurchaseController extends GetxController {
  final InAppPurchase _iap = InAppPurchase.instance;
  final ChatDetailController chatDetailController =
      Get.put(ChatDetailController());

  final InAppPurchaseRepository inAppPurchaseRepository =
      InAppPurchaseRepository();
  final CurrentUserController currentUserController = Get.find();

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

  final Set<String> _androidConsumableIds = {
    'boost_profile01',
    'burger_gift01',
    'cake_gift01',
    'camera_gift01',
    'coffee_gift01',
    'watermelon_gift01',
    'unique_key01',
    'super_gift02',
    'super_gift03',
    'super_gift06',
  };

  final Set<String> _subscriptionIds = {
    'gold_plan',
    'platinum_plan',
    'plus_plan',
  };

  // Purchase context saved when starting a purchase so we can identify what backend call to make
  Map<String, dynamic>? _currentPurchaseContext;

  // Stream subscription so we can cancel on close
  StreamSubscription<List<PurchaseDetails>>? _purchaseSub;

  @override
  void onInit() {
    super.onInit();
    _initializeStore();
    _listenToPurchaseUpdates();
  }

  @override
  void onClose() {
    _purchaseSub?.cancel();
    super.onClose();
  }

  /// ✅ Initialize Store for Android/iOS
  Future<void> _initializeStore() async {
    try {
      isLoading.value = true;
      available = await _iap.isAvailable();

      if (!available) {
        Fluttertoast.showToast(
          msg:
              '❌ Store unavailable — In-App Purchases not available on this device.',
        );
        log("Store unavailable");
        isLoading.value = false;
        return;
      }

      // 🎯 Applying Platform Condition here to query the correct IDs
      final ids = Platform.isIOS
          ? {..._iOSProductIds, ..._iOSConsumableIds} // iOS uses its own set
          : {
              ..._subscriptionIds,
              ..._androidConsumableIds
            }; // Android uses its own set

      log("🎯 Querying store for: $ids");

      // log _iOSConsumableIds

      final response = await _iap.queryProductDetails(ids);

      log("📦 Products fetched: ${response.productDetails.map((e) => e.id).toList()}");

      final fetchedIds = response.productDetails.map((e) => e.id).toSet();
      final missing = ids.difference(fetchedIds);
      log("⚠️ Missing from App Store response: $missing");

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
    } finally {
      isLoading.value = false;
    }
  }

  /// Listen for purchases (both Android + iOS)
  void _listenToPurchaseUpdates() {
    // Make sure we don't attach multiple listeners
    _purchaseSub ??= _iap.purchaseStream.listen((purchases) async {
      for (var purchase in purchases) {
        await _handlePurchaseUpdate(purchase);
      }
    }, onError: (err) {
      log("Purchase stream error: $err");
    });
  }

  /// Handle different purchase states
  Future<void> _handlePurchaseUpdate(PurchaseDetails purchase) async {
    try {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          log("📡 Purchase update — ID: ${purchase.productID}, Status: ${purchase.status.name}");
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
    } catch (e) {
      log("Error handling purchase update: $e");
    }
  }

  /// Verify and Complete Purchase (uses _currentPurchaseContext to pick correct backend call)
  // Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase) async {
  //   try {
  //     // Complete first (so store/OS considers it done)
  //     await _iap.completePurchase(purchase);
  //     log("Purchase complete: ${purchase.purchaseID}");
  //
  //     // Build transaction id and metadata
  //     final transactionId =
  //         "${purchase.purchaseID ?? 'txn'}_${DateTime.now().millisecondsSinceEpoch}";
  //     const currency = "SGD";
  //
  //     // Extract saved context (this was set when user initiated purchase)
  //     final ctx = _currentPurchaseContext ?? {};
  //     String paymentType = ctx["paymentType"]?.toString() ?? "";
  //     if (paymentType.isEmpty) {
  //       if (purchase.productID.toLowerCase().contains("boost")) {
  //         paymentType = "boost";
  //       } else if (purchase.productID.toLowerCase().contains("gift")) {
  //         paymentType = "gift";
  //       } else {
  //         paymentType = "subscription";
  //       }
  //     }
  //
  //     log("💳 Purchase type detected: $paymentType | ProductID: ${purchase.productID}  $currency");
  //
  //     final planName = ctx["planName"]?.toString();
  //     final duration = ctx["duration"]?.toString();
  //     final amount = (ctx["amount"] is num)
  //         ? (ctx["amount"] as num).toDouble()
  //         : (ctx["amount"] == null
  //             ? 0.0
  //             : double.tryParse(ctx["amount"].toString()) ?? 0.0);
  //     final planId = ctx["planId"]?.toString();
  //     final origin = ctx["origin"]?.toString();
  //     log("💳 Purchase type detected: $paymentType | ProductID: ${purchase.productID}  $currency $amount $duration $planId $planName $origin");
  //     if (Platform.isIOS) {
  //       await Future.delayed(const Duration(seconds: 1));
  //     }
  //
  //     // Purchase status string mapping
  //     String purchaseStatus = PurchasePlanStatus.completed.name;
  //     if (purchase.status == PurchaseStatus.purchased ||
  //         purchase.status == PurchaseStatus.restored) {
  //       // Success - pick the correct backend API using paymentType
  //       log("Processing backend call for paymentType: $paymentType");
  //
  //       if (paymentType == "gift" ||
  //           purchase.productID.toLowerCase().contains("gift")) {
  //         // 🎁 Gift backend call (ChatRepository.buyGift expects body format previously used)
  //         chatDetailController.purchaseGift(
  //             context, planId, amount.toInt(), transactionId, purchaseStatus);
  //
  //         Fluttertoast.showToast(msg: "🎁 Gift purchased successfully!");
  //       } else if (paymentType == "boost" ||
  //           purchase.productID.toLowerCase().contains("boost")) {
  //         log("Boost backend call, paymentType: $paymentType");
  //         // 🚀 Boost backend call (use stripeRepository.boostProfile as you had earlier)
  //         final body = {
  //           "transactionId": transactionId,
  //           "amount": 10,
  //           "currency": currency,
  //           "paymentStatus": purchaseStatus,
  //         };
  //         log("Boost body: $body");
  //         log("Boost amount: $amount");
  //
  //         final response = await stripeRepository.boostProfile(body);
  //         if (response["status"] == true) {
  //           context.pop();
  //           AlertMessege.congratulationsDialogue(
  //             context,
  //             imageIcon: AppImages.membershipIcon,
  //             title: "Congratulations",
  //             message: "Your profile has been boosted successfully!",
  //             cancelTap: () {
  //               clearPurchaseContext();
  //               context.pop();
  //             },
  //             buttonText: "Continue",
  //           );
  //         } else {
  //           context.pop();
  //           Fluttertoast.showToast(
  //               msg: response["message"] ?? "Profile boost failed!");
  //         }
  //       } else {
  //         // 💳 Subscription / Plan purchased
  //         // Reuse your existing purchasePlan method to call backend
  //         await purchasePlan(
  //           transactionId,
  //           duration ?? '',
  //           "",
  //           planId ?? '',
  //           amount,
  //           currency,
  //           purchaseStatus,
  //         );
  //
  //         // Navigate to success screen if context is still mounted
  //         if (context.mounted) {
  //           try {
  //             // this means your context must be valid (you passed it in constructor)
  //             // route to the payment success screen
  //             context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
  //               "payment": amount,
  //               "plan": planName,
  //               "origin": origin,
  //             });
  //           } catch (e) {
  //             // If go() is not available in this context (rare), just log
  //             log("Navigation to success screen failed: $e");
  //           }
  //         }
  //       }
  //     } else {
  //       // Non-success mapping (shouldn't usually hit because purchased/restored handled above)
  //       if (purchase.status == PurchaseStatus.pending) {
  //         purchaseStatus = PurchasePlanStatus.pending.name;
  //       } else {
  //         purchaseStatus = PurchasePlanStatus.failed.name;
  //       }
  //       Fluttertoast.showToast(
  //           msg: "Payment not completed: ${purchase.status}");
  //     }
  //   } catch (e) {
  //     log('Error completing purchase: $e');
  //     // Fluttertoast.showToast(msg: "Error completing purchase: $e");
  //   } finally {
  //     // Clear purchase context so new purchases don't reuse old info
  //     clearPurchaseContext();
  //   }
  // }

  /// Verify and Complete Purchase (uses _currentPurchaseContext to pick correct backend call)
  Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase) async {
    try {
      // context.loaderOverlay.show(); // Assuming you hide this later

      // Complete first (so store/OS considers it done). This is crucial for Google Play.
      await _iap.completePurchase(purchase);
      log("Purchase complete: ${purchase.purchaseID}");

      // Build transaction id and metadata
      // final transactionId ="${purchase.purchaseID ?? 'txn'}_${DateTime.now().millisecondsSinceEpoch}";
      const currency = "SGD";

      // 🎯 Extract the purchase token and product ID
      final purchaseToken = purchase.verificationData.serverVerificationData;
      final productId = purchase.productID;

      // Extract saved context (this was set when user initiated purchase)
      final ctx = _currentPurchaseContext ?? {};
      String paymentType = ctx["paymentType"]?.toString() ?? "";
      if (paymentType.isEmpty) {
        if (productId.toLowerCase().contains("boost")) {
          paymentType = "boost";
        } else if (productId.toLowerCase().contains("gift")) {
          paymentType = "gift";
        } else {
          paymentType = "subscription";
        }
      }

      log("💳 Purchase type detected: $paymentType | ProductID: $productId");

      final planName = ctx["planName"]?.toString();
      final duration = ctx["duration"]?.toString();
      final amount = (ctx["amount"] is num)
          ? (ctx["amount"] as num).toDouble()
          : (ctx["amount"] == null
              ? 0.0
              : double.tryParse(ctx["amount"].toString()) ?? 0.0);
      final planId = ctx["planId"]?.toString();
      final origin = ctx["origin"]?.toString();

      log("💳 Purchase details: $paymentType | ProductID: $productId | Amount: $currency $amount | Duration: $duration | PlanID: $planId | Plan Name: $planName | Origin: $origin");

      // iOS/Android specific delay (kept from your original code)
      if (Platform.isIOS) {
        await Future.delayed(const Duration(seconds: 1));
      }

      // Purchase status string mapping
      String purchaseStatus = PurchasePlanStatus.completed.name;
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        // Build common body with verification data
        // 🔑 This is the data you MUST send to your backend for verification
        // final commonBody = {
        //   "transactionId": transactionId,
        //   "amount": amount,
        //   "currency": currency,
        //   "paymentStatus": purchaseStatus,
        //   "productId": productId,
        //   "purchaseToken": purchaseToken, // <--- THE CRITICAL TOKEN
        //   "planId": planId, // Included for context in gift/boost
        //   "platform": Platform.isIOS ? "ios" : "android",
        // };

        log("Processing backend call for paymentType: $paymentType");

        if (paymentType == "gift" || productId.toLowerCase().contains("gift")) {
          // 🎁 Gift backend call: Token must be verified on the server
          // You MUST update your ChatDetailController logic to accept and send the token to the server

          print("Plan id in purchase gift: $planId");
          print("Purchase token in purchase gift: $purchaseToken");
          print("Purchase ID in purchase gift: ${purchase.purchaseID}");
          print("Purchase status in purchase gift: $purchaseStatus");
          print(
              "Platform in purchase gift: ${Platform.isIOS ? "ios" : "android"}");
          print("Product ID in purchase gift: $productId");
          print("Plan name in purchase gift: $planName");
          print("Duration in purchase gift: $duration");
          print("Amount in purchase gift: $amount");
          print("Plan ID in purchase gift: $planId");

          // **Note:** Your existing call uses limited parameters. A robust solution
          // is to update 'purchaseGift' to accept the verification token.
          chatDetailController.purchaseGift(
              context,
              planId,
              amount.toInt(),
              purchase.purchaseID ?? '',
              purchaseStatus,
              Platform.isIOS ? "ios" : "android",
              purchaseToken,
              productId);

          // If you were to send the token, it would look like this (requires API change):
          // await stripeRepository.verifyConsumablePurchase(commonBody);

          Fluttertoast.showToast(msg: "🎁 Gift purchased successfully!");
        } else if (paymentType == "boost" ||
            productId.toLowerCase().contains("boost")) {
          // 🚀 Boost backend call: Token must be verified on the server
          log("Boost backend call, paymentType: $paymentType");

          try {
            context.loaderOverlay.show();
            final body = {
              "transactionId": purchase.purchaseID,
              "amount": amount,
              "currency": currency,
              "paymentStatus": purchaseStatus,
              "platform": Platform.isIOS ? "ios" : "android",
              "purchaseToken": purchaseToken,
              "productId": productId,
            };

            print("Body of boost profile: $body");

            // Send the complete verification body
            final response = await inAppPurchaseRepository.boostProfile(body);

            if (response["status"] == true) {
              // context.pop();
              AlertMessege.congratulationsDialogue(
                context,
                imageIcon: AppImages.membershipIcon,
                title: "Congratulations",
                message: "Your profile has been boosted successfully!",
                cancelTap: () {
                  clearPurchaseContext();
                  context.pop();
                },
                buttonText: "Continue",
              );
            }
            // else {
            //   context.pop();
            //   // Fluttertoast.showToast(
            //   //     msg: response["message"] ?? "Profile boost failed!");
            // }
          } catch (e) {
            log("Error in boost profile: $e");
          } finally {
            context.loaderOverlay.hide();
          }
        } else {
          // 💳 Subscription / Plan purchased: Token must be verified on the server
          // Call backend with full token details
          print(
              "Local verification data: ${purchase.verificationData.localVerificationData} | Server verification data: ${purchase.verificationData.serverVerificationData}");
          print(" Source: ${purchase.verificationData.source}");

          print(
              "Product ID: $productId \n Purchase ID: ${purchase.purchaseID} \n Server Verification Data: ${purchase.verificationData.serverVerificationData}");

          if (Platform.isAndroid) {
            await verifyPurchasePlanGoogle(
              productId,
              productId,
              purchaseToken, // purchase token
              purchase.purchaseID ?? '',
              currentUserController.userModel.value?.data?.userId ?? '',
              amount,
              0,
              int.parse(duration ?? '0'),
            );
          } else {
            await purchasePlan(
              purchase.purchaseID ?? '',
              duration ?? '',
              "", 
              planId ?? '',
              amount,
              currency,
              purchaseStatus,
              purchase.verificationData.serverVerificationData, // <--- Pass the token to the subscription handler
            );

            // Navigate to success screen if context is still mounted
          }

          // Navigate to success screen if context is still mounted
          if (context.mounted && purchase.status == PurchaseStatus.purchased ||
              purchase.status == PurchaseStatus.restored) {
            try {
              context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
                "payment": amount,
                "plan": planName,
                "origin": origin,
              });
            } catch (e) {
              log("Navigation to success screen failed: $e");
            }
          } else {
            print("Purchase status is not purchased or restored");
            Fluttertoast.showToast(
                msg: "Payment not completed: ${purchase.status}");
            print("status of purchase in condi${purchase.status}");
          }
        }
      } else {
        // Non-success mapping (shouldn't usually hit because purchased/restored handled above)
        if (purchase.status == PurchaseStatus.pending) {
          purchaseStatus = PurchasePlanStatus.pending.name;
        } else {
          purchaseStatus = PurchasePlanStatus.failed.name;
        }
        Fluttertoast.showToast(
            msg: "Payment not completed: ${purchase.status}");
      }
    } catch (e) {
      log('Error completing purchase: $e');

      // Fluttertoast.showToast(msg: "Error completing purchase: $e");
    } finally {
      context.loaderOverlay.hide();
      // Clear purchase context so new purchases don't reuse old info
      clearPurchaseContext();
    }
  }

// NOTE: You MUST update the signature of your purchasePlan method
// to accept the purchaseToken string, as shown in the previous response.

  /// Handle Purchase Errors
  void _handlePurchaseError(PurchaseDetails purchase) {
    log("❌ Error: ${purchase.error}");
    // Fluttertoast.showToast(
    //   msg: 'Payment Failed — ${purchase.error?.message ?? "Unknown error"}',
    //   backgroundColor: Colors.red,
    // );
  }

  /// ✅ Utility to clear context manually
  void clearPurchaseContext() {
    _currentPurchaseContext = null;
    log("🧹 Cleared purchase context.");
  }

  /// Start Purchase Flow for given product ID
  Future<void> _buyProduct(
    String productId, {
    String? planName,
    String? duration,
    double? amount,
    String? planId,
    String? origin,
    String? paymentType,
  }) async {
    try {
      log("🛍️ Buying product _buyProduct : $productId");
      _currentPurchaseContext = {
        'productId': productId,
        'planName': planName,
        'duration': duration,
        'amount': amount,
        'planId': planId,
        'origin': origin,
        'paymentType': paymentType,
      };

      final product = products.firstWhere(
        (p) => p.id == productId,
        orElse: () => throw Exception("Product not found: $productId"),
      );

      // Check if the product is a Consumable based on platform-specific IDs
      final bool isConsumable = Platform.isIOS
          ? _iOSConsumableIds.contains(productId)
          : _androidConsumableIds.contains(productId);

      log("🎯 ~~isConsumable: $isConsumable");

      if (isConsumable) {
        // Consumable (gift / boost)
        final purchaseParam = PurchaseParam(productDetails: product);
        await _iap.buyConsumable(purchaseParam: purchaseParam);
        log("🛍️ Consumable purchase initiated: $productId");
      } else {
        // Subscription flow
        final purchaseParam = PurchaseParam(
          productDetails: product,
          applicationUserName: null, // Add a user ID if needed
        );
        await _iap.buyNonConsumable(purchaseParam: purchaseParam);
        log("🌟 Subscription purchase initiated: $productId");
      }
    } catch (e, s) {
      log('Error buying product: $e');
      Fluttertoast.showToast(msg: 'Error initiating purchase: $e');
      clearPurchaseContext();
    }
  }

  /// Main Entry for Payments (from UI) — Subscriptions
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

      if (_purchaseSub == null) {
        _listenToPurchaseUpdates();
        log("🔁 Reattached purchase listener before buying.");
      }

      log("🪙 Initiating payment for product ID: $productId");
      await _buyProduct(productId,
          planName: planName,
          duration: duration,
          amount: amount,
          planId: planId,
          origin: origin,
          paymentType: "subscription");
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

  /// ✅ Handle Consumable (Gift or Boost) Payments
  Future<void> handleOneTimePurchase({
    required String productId,
    required double amount,
    required String planId,
    String paymentType = "gift",
    String? currency,
  }) async {
    try {
      // context.loaderOverlay.show();

      if (!available) await _initializeStore();

      log("🎯 ~~productId: $productId");
      log("🎯 ~~available: $available");

      // 🎯 FIX: Check against the correct platform-specific ID set
      final bool isValidConsumable = Platform.isIOS
          ? _iOSConsumableIds.contains(productId)
          : _androidConsumableIds
              .contains(productId); // Check the Android-specific set

      if (!isValidConsumable) {
        throw Exception(
            "Invalid consumable product: $productId. Not found in platform-specific list.");
      }

      if (_purchaseSub == null) {
        _listenToPurchaseUpdates();
        log("🔁 Reattached purchase listener before buying.");
      }

      await _buyProduct(productId,
          amount: amount, planId: planId, paymentType: paymentType);

      log("🎁 One-time product initiated: $productId");
    } catch (e, s) {
      log("Error handling one-time purchase: $e --->> $s");
      Fluttertoast.showToast(
        msg: 'Error processing purchase.',
        backgroundColor: Colors.red,
      );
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

  String getiOSGiftProductId(String giftName) {
    giftName = giftName.toLowerCase().trim();

    if (giftName.contains("cake")) return "cakeGift";
    if (giftName.contains('key') || giftName.contains('love key'))
      return "uniqueKey";
    if (giftName.contains("burger") || giftName.contains('bell'))
      return "burgerGift";
    if (giftName.contains("coffee") || giftName.contains('heart'))
      return "coffeeGift";
    if (giftName.contains("watermelon") || giftName.contains('love pills'))
      return "watermelonGift";
    if (giftName.contains("camera") || giftName.contains('kiss'))
      return "cameraGift";
    if (giftName.contains("box 1")) return "superGift2";
    if (giftName.contains("box 2")) return "superGift3";
    if (giftName.contains("box 3")) return "superGift6";
    if (giftName.contains("boost")) return "boostProfile";

    return "";
  }

  String getGiftProductId(String giftName) {
    giftName = giftName.toLowerCase().trim();

    // Mapping for iOS (Original IDs)
    final Map<String, String> iOsMap = {
      "cake": "cakeGift",
      'key': "uniqueKey",
      'love key': "uniqueKey",
      "burger": "burgerGift",
      'bell': "burgerGift",
      "coffee": "coffeeGift",
      'heart': "coffeeGift",
      "watermelon": "watermelonGift",
      'love pills': "watermelonGift",
      "camera": "cameraGift",
      'kiss': "cameraGift",
      "box 1": "superGift2",
      "box 2": "superGift3",
      "box 3": "superGift6",
      "boostProfile": "boostProfile",
    };

    // ✅ Mapping for Android (New Play Console IDs)
    final Map<String, String> androidMap = {
      "cake": "cake_gift01",
      'key': "unique_key01",
      'love key': "unique_key01",
      "burger": "burger_gift01",
      'bell': "burger_gift01",
      "coffee": "coffee_gift01",
      'heart': "coffee_gift01",
      "watermelon": "watermelon_gift01",
      'love pills': "watermelon_gift01",
      "camera": "camera_gift01",
      'kiss': "camera_gift01",
      "box 1": "super_gift02",
      "box 2": "super_gift03",
      "box 3": "super_gift06",
      "boost": "boost_profile01",
    };

    // gift name
    log("🎯 Gift name: $giftName");

    // Select the map based on the platform
    final Map<String, String> map = Platform.isAndroid ? androidMap : iOsMap;

    log("🎯 Map: $map");

    // Search the gift name in the map keys
    for (var key in map.keys) {
      if (giftName.contains(key)) {
        log("🎯 Key: $key");
        log("🎯 Map[key]: ${map[key]}");
        return map[key]!;
      }
    }

    return "";
  }

  /// ✅ Call backend API after purchase
  Future<void> verifyPurchasePlanGoogle(
      String googleProductId,
      String googleBasePlanId,
      String purchaseToken,
      String orderId,
      String userId,
      double amount,
      int discountAmount,
      int planDuration) async {
    log('Sending purchase to backend for plan: $googleBasePlanId');
    print('Sending purchase to backend for plan: $googleBasePlanId');
    try {
      final body = {
        "googleProductId": googleProductId,
        "googleBasePlanId": googleBasePlanId,
        "purchaseToken": purchaseToken,
        "orderId": orderId,
        "userId": userId,
        "packageName": "com.hooha.hooha",
        "amount": amount,
        "discountAmount": discountAmount,
        "planDuration": planDuration
      };

      log("Backend body: $body");
      print("Backend body: $body");
      final response =
          await inAppPurchaseRepository.verifyPurchasePlanGoogle(body);

      print("Response: $response");
      print("Response status: ${response["status"]}");
      print("Response message: ${response["message"]}");

      if (response["status"] == false) {
        Fluttertoast.showToast(
            msg: "❌ Plan activation failed!", timeInSecForIosWeb: 10);
        Container(
          color: Colors.white,
          child: Text(
            'respose ${response["message"]}',
            style: TextStyle(color: Colors.black),
          ),
        );
        print(
            "👟👟👟Error in verifyPurchasePlanGoogle STATUS IS FALSE: ${response["message"]}");
      }
      Fluttertoast.showToast(msg: "🎉 Plan activated successfully!");
    } catch (e, s) {
      log("Error in verifyPurchasePlanGoogle: $e");
      print("Error in verifyPurchasePlanGoogle: $e");

      print("STACK Error in verifyPurchasePlanGoogle: $s");
      // Fluttertoast.showToast(msg: "Backend Error: $e");
    }
  }

  Future<void> purchasePlan(
    String transactionId,
    String duration,
    String couponCode,
    String planId,
    double amount,
    String currency,
    String paymentStatus,
    String purchaseToken,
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
        "purchaseToken":  purchaseToken,  
        "platform": Platform.isIOS ? "ios" : "android",
      };

      log("Backend body: $body");
      await inAppPurchaseRepository.purchasePlan(body);
      Fluttertoast.showToast(msg: "🎉 Plan activated successfully!");
    } catch (e) {
      log("Error in purchasePlan: $e");
      // Fluttertoast.showToast(msg: "Backend Error: $e");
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

// import '../../../routes/app_pages.dart';
// import '../../../stripe/controller/stripe_controller.dart';
// import '../../../stripe/repository/stripe_repository.dart';

// class InAppPurchaseController extends GetxController {
//   final InAppPurchase _iap = InAppPurchase.instance;
//   final StripeRepository stripeRepository = StripeRepository();

//   RxBool isLoading = false.obs;
//   List<ProductDetails> products = [];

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

//   bool available = false;

//   @override
//   void onInit() {
//     super.onInit();
//     _initializeStore();
//     _listenToPurchaseUpdates();
//   }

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

//     final response = await _iap.queryProductDetails(_kProductIds);
//     if (response.error != null) {
//       isLoading.value = false;
//       Fluttertoast.showToast(
//         msg: 'Error fetching products: ${response.error!.message}',
//       );
//       log("Error fetching products: ${response.error!.message}");
//       return;
//     }

//     products = response.productDetails;
//     log("Fetched ${products.length} products from App Store");
//     isLoading.value = false;
//   }

//   // ✅ Listen to Purchase Updates
//   void _listenToPurchaseUpdates() {
//     _iap.purchaseStream.listen((purchases) async {
//       for (var purchase in purchases) {
//         await _handlePurchaseUpdate(purchase);
//       }
//     });
//   }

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

//   // ✅ Verify and Complete Purchase
//   Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase,
//       {BuildContext? context,
//       String? planName,
//       String? duration,
//       double? amount,
//       String? planId,
//       String? origin}) async {
//     try {

//       await _iap.completePurchase(purchase);

//       log("Purchase complete: ${purchase.purchaseID}");

//       log("plan id 222222 : $planId");

//       String status = purchase.status.name;
//       String purchaseStatus = '';

//       log("inm apop status : ${purchase.status.name}");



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

//   // ✅ Handle Purchase Errors
//   void _handlePurchaseError(PurchaseDetails purchase) {
//     log("Error: ${purchase.error}");
//     Fluttertoast.showToast(
//       msg: 'Payment Failed — ${purchase.error?.message ?? "Unknown error"}',
//       backgroundColor: Colors.red,
//       textColor: Colors.white,
//     );
//   }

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

//         // Handle successful purchase
//         // if (
//         // purchase.productID == productId &&
//         //     purchase.status == PurchaseStatus.purchased) {
//         print("Purchase successful for product: $productId");

//         // Complete the successful purchase
//         await _iap.completePurchase(purchase);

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

//   // ✅ Main entry from UI (e.g., when user taps a plan)
//   Future<void> handleIOSPayment(
//       {String? planName,
//       // String? transactionId,
//       String? planId,
//       double? amount,
//       String? duration,
//       String? currency,

//       //String? paymentStatus,
//       // String? couponCode,
//       String? origin}) async {
//     try {
//       isLoading.value = true;
//       if (!available) await _initializeStore();

//       String productId = _getProductIdFromPlan(planName!, duration!);
//       print('product id is ${productId}');
//       if (productId.isEmpty) throw Exception("Invalid plan name or duration");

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

//   // ✅ Map Plan Name + Duration → Product ID
//   String _getProductIdFromPlan(String planName, String duration) {
//     planName = planName.toLowerCase();
//     duration = duration.toLowerCase();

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

//       log("body : $body");

//       // TODO: Call your backend API here
//       await stripeRepository.purchasePlan(body);

//       Fluttertoast.showToast(msg: "Plan activated successfully!");
//     } catch (e) {
//       log("Error in purchasePlan: $e");
//     }
//   }
// }

// enum PurchasePlanStatus {
//   completed,
//   pending,
//   failed,
// }


//  / ✅ Verify and Complete Purchase
  
//   Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase,
//       {String? planName,
//       String? duration,
//       double? amount,
//       String? planId,
//       String? origin,
//       String? paymentType}) async {
//     try {
//       await _iap.completePurchase(purchase);
//       log("Purchase complete: ${purchase.purchaseID}");

//       String status = purchase.status.name;
//       String purchaseStatus = '';

//       final transactionId =
//           "${purchase.purchaseID}_${DateTime.now().millisecondsSinceEpoch}";
//       final currency = "SGD";

//       log("in app purchase status : ${purchase.status.name}");
//       if (paymentType == "gift") {
//         // 🎁 Handle gift purchase
//         final body = {
//           "transactionId": transactionId,
//           "giftId": planId ?? '',
//           "amount": amount ?? 0.0,
//           "currency": currency,
//           "paymentStatus": purchaseStatus,
//         };

//         log("Gift Purchase body: $body");

//         await ChatRepository().buyGift(body);
//         Fluttertoast.showToast(msg: "🎁 Gift purchased successfully!");
//       } else if (paymentType == "boost") {
//         // 🚀 Handle boost purchase
//         final body = {
//           "transactionId": transactionId,
//           "amount": amount ?? 0.0,
//           "currency": currency,
//           "paymentStatus": purchaseStatus,
//         };
//         log("Boost body: $body");

//         final response = await stripeRepository.boostProfile(body);
//         if (response["status"] == true) {
//           Fluttertoast.showToast(msg: "🚀 Profile boosted successfully!");
//         } else {
//           Fluttertoast.showToast(msg: "❌ Profile boost failed!");
//         }
//       } else {
//         if (status == "purchased" || status == "restored") {
//           log("in app purchase status purchased or restored");
//           purchaseStatus = PurchasePlanStatus.completed.name;
//           await purchasePlan(
//             "${purchase.purchaseID}_${DateTime.now().toString()}",
//             duration ?? '',
//             "",
//             planId ?? '',
//             amount ?? 0.0,
//             "SGD",
//             purchaseStatus,
//           );
//           if (context.mounted) {
//             log("in app purchase status - context is mounted");
//             context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
//               "payment": amount, // need to be fixed later as per coupon code
//               "plan": planName,
//               "origin": origin,
//             });
//           }
//         } else if (status == "canceled") {
//           purchaseStatus = PurchasePlanStatus.failed.name;
//         } else if (status == "pending") {
//           purchaseStatus = PurchasePlanStatus.pending.name;
//         } else if (status == "error") {
//           purchaseStatus = PurchasePlanStatus.failed.name;
//         }
//       }
//     } catch (e) {
//       log('Error completing purchase: $e');
//     }
//   }



//   /// ✅ Start Purchase Flow for given product ID
//   Future<void> _buyProduct(String productId,
//       {String? planName,
//       String? duration,
//       double? amount,
//       String? planId,
//       String? origin,
//       String? paymentType}) async {
//     try {
//       final product = products.firstWhere(
//         (p) => p.id == productId,
//         orElse: () => throw Exception("Product not found: $productId"),
//       );

//       if (_consumableIds.contains(productId)) {
//         // 🎁 Handle consumable purchases (gift/boost)
//         final purchaseParam = PurchaseParam(productDetails: product);
//         await _iap.buyConsumable(purchaseParam: purchaseParam);
//         log("🛍️ Consumable purchase initiated: $productId");
//       } else {
//         // 💳 Handle subscription flow
//         PurchaseParam purchaseParam;

//         if (Platform.isAndroid && duration != null) {
//           // --- START ANDROID SUBSCRIPTION LOGIC ---
//           print('product ${product} and duration ${duration}');
//           final offerDetails = _getAndroidOfferDetails(product, duration);

//           if (offerDetails == null) {
//             throw Exception(
//                 "Subscription offer not found for duration: $duration");
//           }

//           // Create the Android-specific purchase parameter with the offerToken
//           purchaseParam = GooglePlayPurchaseParam(
//             productDetails: product,
//             // This is the crucial part that specifies the duration/offer!
//             offerToken: offerDetails.offerIdToken,
//           );
//           // --- END ANDROID SUBSCRIPTION LOGIC ---
//         } else {
//           // This path is for iOS or Non-Subscription products on Android (if you had any)
//           purchaseParam = PurchaseParam(productDetails: product);
//         }

//         await _iap.buyNonConsumable(purchaseParam: purchaseParam);
//         log("💳 Subscription purchase initiated: $productId");

//         // // --- old code for ios : recheck it ---
//         // print("Purchase successful for product: $productId");
//         // _iap.purchaseStream.listen((purchases) async {
//         //   for (var purchase in purchases) {
//         //     // Handle pending purchase: Complete it first before proceeding with the new one
//         //     if (purchase.productID == productId &&
//         //         purchase.status == PurchaseStatus.pending) {
//         //       print(
//         //           "Pending purchase detected for product: $productId. Completing purchase.");
//         //       await _iap.completePurchase(purchase);
//         //     }

//         //     // Handle successful purchase
//         //     // if (
//         //     // purchase.productID == productId &&
//         //     //     purchase.status == PurchaseStatus.purchased) {
//         //     print("Purchase successful for product: $productId");

//         //     // Complete the successful purchase
//         //     await _iap.completePurchase(purchase);

//         //     log("plan id 3333 : $planId");
//         //     // update it to backend
//         //     _verifyAndCompletePurchase(purchase,
//         //         planName: planName,
//         //         duration: duration,
//         //         amount: amount,
//         //         planId: planId,
//         //         origin: origin,
//         //         paymentType: paymentType);
//         //   }
//         // });
//       }
//     } catch (e) {
//       log('Error buying product: $e');
//       Fluttertoast.showToast(msg: 'Error starting purchase: $e');
//     }
//   }