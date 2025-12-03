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
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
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
  RxBool isPurchasing = false.obs;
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

  final Set<String> _processedPurchases = {};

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
          ? {..._iOSProductIds, ..._iOSConsumableIds}
          : {
              ..._subscriptionIds,
              ..._androidConsumableIds
            }; // Android uses its own set

      log("🎯 Querying store for: $ids");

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
  // Future<void> _handlePurchaseUpdate(PurchaseDetails purchase) async {
  //   if (_processedPurchases.contains(purchase.purchaseID)) {
  //     log("⚠️ Duplicate purchase event ignored: ${purchase.purchaseID}");
  //     return;
  //   }
  //   try {
  //     switch (purchase.status) {
  //       case PurchaseStatus.pending:
  //         log("📡 Purchase update — ID: ${purchase.productID}, Status: ${purchase.status.name}");
  //         break;
  //       case PurchaseStatus.purchased:
  //       case PurchaseStatus.restored:
  //         log("✅ Purchase successful: ${purchase.productID}");
  //         await _verifyAndCompletePurchase(purchase);
  //         break;
  //       case PurchaseStatus.error:
  //         _handlePurchaseError(purchase);
  //         break;
  //       default:
  //         break;
  //     }
  //   } catch (e) {
  //     log("Error handling purchase update: $e");
  //   }
  // }

  Future<void> _handlePurchaseUpdate(PurchaseDetails purchase) async {
    if (_processedPurchases.contains(purchase.purchaseID)) {
      log("⚠️ Duplicate purchase event ignored: ${purchase.purchaseID}");
      return;
    }

    switch (purchase.status) {
      case PurchaseStatus.pending:
        log("⌛ Pending purchase: ${purchase.productID}");
        break;
      case PurchaseStatus.purchased:
      case PurchaseStatus.restored:
        _processedPurchases.add(purchase.purchaseID ?? '');
        await _processPurchase(purchase);
        break;
      case PurchaseStatus.error:
        _handlePurchaseError(purchase);
        break;
      default:
        break;
    }
  }

  Future<void> _processPurchase(PurchaseDetails purchase) async {
    await _iap.completePurchase(purchase);
    final ctx = Map<String, dynamic>.from(_currentPurchaseContext ?? {});
    _currentPurchaseContext = null;

    final productId = purchase.productID;
    final purchaseToken = purchase.verificationData.serverVerificationData;
    String paymentType = ctx["paymentType"] ?? "";

    if (paymentType.isEmpty) {
      if (productId.contains("boost"))
        paymentType = "boost";
      else if (productId.contains("gift"))
        paymentType = "gift";
      else
        paymentType = "subscription";
    }

    log("🧾 Processing $paymentType purchase for $productId");

    try {
      if (paymentType == "gift") {
        await _handleGiftPurchase(purchase, ctx);
      } else if (paymentType == "boost") {
        await _handleBoostPurchase(purchase, ctx);
      } else {
        await _handleSubscriptionPurchase(purchase, ctx);
      }
    } catch (e) {
      log("💥 Purchase processing failed: $e");
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
      clearPurchaseContext();
    }
  }

  Future<void> _handleGiftPurchase(PurchaseDetails p, Map ctx) async {
    final productId = p.productID;
    if (!_iOSConsumableIds.contains(productId) &&
        !_androidConsumableIds.contains(productId)) {
      log("🚫 Invalid consumable gift: $productId");
      return;
    }

    final body = {
      "transactionId": p.purchaseID,
      "giftId": ctx["planId"],
      "amount": (ctx["amount"] ?? 0).round(),
      "currency": "SGD",
      "paymentStatus": "completed",
      "platform": Platform.isIOS ? "ios" : "android",
      "purchaseToken": p.verificationData.serverVerificationData,
      "productId": productId,
    };

    log("🎁 Gift purchase body: $body");
    await chatDetailController.purchaseGift(
      context,
      ctx["planId"],
      (ctx["amount"] ?? 0).toInt(),
      p.purchaseID ?? '',
      "completed",
      Platform.isIOS ? "ios" : "android",
      p.verificationData.serverVerificationData,
      productId,
    );

    Fluttertoast.showToast(msg: "🎉 Gift purchased successfully!");
  }

  Future<void> _handleBoostPurchase(PurchaseDetails p, Map ctx) async {
    final body = {
      "transactionId": p.purchaseID,
      "amount": ctx["amount"],
      "currency": "SGD",
      "paymentStatus": "completed",
      "platform": Platform.isIOS ? "ios" : "android",
      "purchaseToken": p.verificationData.serverVerificationData,
      "productId": p.productID,
    };

    final response = await inAppPurchaseRepository.boostProfile(body);
    if (response["status"] == true && context.mounted) {
      AlertMessege.congratulationsDialogue(
        context,
        imageIcon: AppImages.membershipIcon,
        title: "Congratulations",
        message: "Your profile has been boosted successfully!",
        cancelTap: () => context.pop(),
        buttonText: "Continue",
      );
    }
  }

  Future<void> _handleSubscriptionPurchase(PurchaseDetails p, Map ctx) async {
    final productId = p.productID;
    final amount = (ctx["amount"] ?? 0.0) as double;
    final duration = int.tryParse(ctx["duration"]?.toString() ?? '0') ?? 0;

    if (Platform.isAndroid) {
      try {
        isPurchasing.value = true;
        debugPrint('------->>>>>> productId  $productId');
        debugPrint('------->>>>>> p.verificationData.serverVerificationData  ${p.verificationData.serverVerificationData}');
        debugPrint('------->>>>>> duration  $duration');
        debugPrint('------->>>>>> amount  $amount'); 
        
        await verifyPurchasePlanGoogle(
          productId,
          productId,
          p.verificationData.serverVerificationData,
          p.purchaseID ?? '',
          currentUserController.userModel.value?.data?.userId ?? '',
          amount,
          0,
          duration,
        );
        if (context.mounted) {
          context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
            "payment": amount,
            "plan": ctx["planName"],
            "origin": ctx["origin"],
          });
        }
      } catch (e) {
        log("Error in verifyPurchasePlanGoogle: $e");
      } finally {
        isPurchasing.value = false;
      }
    } else {
      try {
        isPurchasing.value = true;
        await verifyPurchasePlanIOS(p.verificationData.serverVerificationData,
            productId, duration, amount, 0, ctx["planId"]);

        if (context.mounted) {
          context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
            "payment": amount,
            "plan": ctx["planName"],
            "origin": ctx["origin"],
          });
        }
      } catch (e) {
        log("Error in verifyPurchasePlanIOS: $e");
      } finally {
        isPurchasing.value = false;
      }
    }
  }

  /// Verify and Complete Purchase (uses _currentPurchaseContext to pick correct backend call)
  // Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase) async {
  //   try {
  //     // Complete first (so store/OS considers it done). This is crucial for Google Play.
  //     await _iap.completePurchase(purchase);
  //     log("Purchase complete: ${purchase.purchaseID}");

  //     // Build transaction id and metadata
  //     // final transactionId ="${purchase.purchaseID ?? 'txn'}_${DateTime.now().millisecondsSinceEpoch}";
  //     const currency = "SGD";

  //     // 🎯 Extract the purchase token and product ID
  //     final purchaseToken = purchase.verificationData.serverVerificationData;
  //     final productId = purchase.productID;

  //     // Extract saved context (this was set when user initiated purchase)
  //     final ctx = _currentPurchaseContext ?? {};
  //     String paymentType = ctx["paymentType"]?.toString() ?? "";
  //     if (paymentType.isEmpty) {
  //       if (productId.toLowerCase().contains("boost")) {
  //         paymentType = "boost";
  //       } else if (productId.toLowerCase().contains("gift")) {
  //         paymentType = "gift";
  //       } else {
  //         paymentType = "subscription";
  //       }
  //     }

  //     log("💳 Purchase type detected: $paymentType | ProductID: $productId");

  //     final planName = ctx["planName"]?.toString();
  //     final duration = ctx["duration"]?.toString();
  //     final amount = (ctx["amount"] is num)
  //         ? (ctx["amount"] as num).toDouble()
  //         : (ctx["amount"] == null
  //             ? 0.0
  //             : double.tryParse(ctx["amount"].toString()) ?? 0.0);
  //     final planId = ctx["planId"]?.toString();
  //     final origin = ctx["origin"]?.toString();

  //     log("💳 Purchase details: $paymentType | ProductID: $productId | Amount: $currency $amount | Duration: $duration | PlanID: $planId | Plan Name: $planName | Origin: $origin");

  //     // iOS/Android specific delay (kept from your original code)
  //     if (Platform.isIOS) {
  //       await Future.delayed(const Duration(seconds: 1));
  //     }

  //     // Purchase status string mapping
  //     String purchaseStatus = PurchasePlanStatus.completed.name;
  //     if (purchase.status == PurchaseStatus.purchased ||
  //         purchase.status == PurchaseStatus.restored) {
  //       log("Processing backend call for paymentType: $paymentType");

  //       if (paymentType == "gift" || productId.toLowerCase().contains("gift")) {
  //         // 🎁 Gift backend call: Token must be verified on the server
  //         chatDetailController.purchaseGift(
  //             context,
  //             planId,
  //             amount.toInt(),
  //             purchase.purchaseID ?? '',
  //             purchaseStatus,
  //             Platform.isIOS ? "ios" : "android",
  //             purchaseToken,
  //             productId);

  //         Fluttertoast.showToast(msg: "🎁 Gift purchased successfully!");
  //       } else if (paymentType == "boost" ||
  //           productId.toLowerCase().contains("boost")) {
  //         // 🚀 Boost backend call: Token must be verified on the server
  //         log("Boost backend call, paymentType: $paymentType");

  //         try {
  //           context.loaderOverlay.show();
  //           final body = {
  //             "transactionId": purchase.purchaseID,
  //             "amount": amount,
  //             "currency": currency,
  //             "paymentStatus": purchaseStatus,
  //             "platform": Platform.isIOS ? "ios" : "android",
  //             "purchaseToken": purchaseToken,
  //             "productId": productId,
  //           };

  //           print("Body of boost profile: $body");

  //           // Send the complete verification body
  //           final response = await inAppPurchaseRepository.boostProfile(body);

  //           if (response["status"] == true) {
  //             // context.pop();
  //             AlertMessege.congratulationsDialogue(
  //               context,
  //               imageIcon: AppImages.membershipIcon,
  //               title: "Congratulations",
  //               message: "Your profile has been boosted successfully!",
  //               cancelTap: () {
  //                 clearPurchaseContext();
  //                 context.pop();
  //               },
  //               buttonText: "Continue",
  //             );
  //           }
  //         } catch (e) {
  //           log("Error in boost profile: $e");
  //         } finally {
  //           context.loaderOverlay.hide();
  //         }
  //       } else {
  //         // 💳 Subscription / Plan purchased: Token must be verified on the server

  //         log("Local verification data: ${purchase.verificationData.localVerificationData} | Server verification data: ${purchase.verificationData.serverVerificationData}");

  //         if (kDebugMode) {
  //           print(" Source: ${purchase.verificationData.source}");
  //         }

  //         log("Product ID: $productId \n Purchase ID: ${purchase.purchaseID}");

  //         if (Platform.isAndroid) {
  //           await verifyPurchasePlanGoogle(
  //             productId,
  //             productId,
  //             purchaseToken, // purchase token
  //             purchase.purchaseID ?? '',
  //             currentUserController.userModel.value?.data?.userId ?? '',
  //             amount,
  //             0,
  //             int.parse(duration ?? '0'),
  //           );
  //         } else {
  //           // Use server verification data for iOS (with refreshed receipt)
  //           log("Using server verification data for iOS verification");

  //           await verifyPurchasePlanIOS(
  //             purchase.verificationData.serverVerificationData,
  //             productId,
  //             int.parse(duration ?? '0'),
  //             amount,
  //             0,
  //           );
  //         }

  //         // Navigate to success screen if context is still mounted
  //         if (context.mounted && purchase.status == PurchaseStatus.purchased ||
  //             purchase.status == PurchaseStatus.restored) {
  //           try {
  //             context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
  //               "payment": amount,
  //               "plan": planName,
  //               "origin": origin,
  //             });
  //           } catch (e) {
  //             log("Navigation to success screen failed: $e");
  //           }
  //         } else {
  //           print("Purchase status is not purchased or restored");
  //           Fluttertoast.showToast(
  //               msg: "Payment not completed: ${purchase.status}");
  //           print("status of purchase in condi${purchase.status}");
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
  //     context.loaderOverlay.hide();
  //     // Clear purchase context so new purchases don't reuse old info
  //     clearPurchaseContext();
  //   }
  // }

  /// Handle Purchase Errors
  void _handlePurchaseError(PurchaseDetails purchase) {
    log("❌ Error: ${purchase.error}");
  }

  /// ✅ Utility to clear context manually
  void clearPurchaseContext() {
    _currentPurchaseContext = null;
    log("🧹 Cleared purchase context.");
  }

  /// iOS Offer Code Redemption
  Future<void> showRedeemCodeSheet() async {
    try {
      final InAppPurchaseStoreKitPlatformAddition iosAddition =
          _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();

      // ⚠️ Apple requires a user-triggered action (e.g., button press)
      await iosAddition.presentCodeRedemptionSheet();

      log("🎟️ Offer Code Redemption Sheet displayed successfully.");
    } catch (e) {
      log("❌ Failed to present Redeem Code sheet: $e");
      Fluttertoast.showToast(msg: "Unable to show redeem code sheet.");
    }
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

      // Refresh receipt for iOS before starting purchase
      if (Platform.isIOS) {
        final InAppPurchaseStoreKitPlatformAddition iosPlatformAddition =
            _iap.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
        await iosPlatformAddition.refreshPurchaseVerificationData();
        log("🔄 iOS receipt refresh initiated before purchase");
      }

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
    } catch (e) {
      log('Error buying product: $e');
      // Fluttertoast.showToast(msg: 'Error initiating purchase: $e');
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
      // isPurchasing.value = true;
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
    } catch (e, s) {
      log("Error in verifyPurchasePlanGoogle: $e");
      print("Error in verifyPurchasePlanGoogle: $e");

      print("STACK Error in verifyPurchasePlanGoogle: $s");
      // Fluttertoast.showToast(msg: "Backend Error: $e");
    } finally {
      // isPurchasing.value = false;
    }
  }

  Future<void> verifyPurchasePlanIOS(
    String receiptData,
    String productId,
    int planDuration,
    double amount,
    double discountAmount,
    String planId,
  ) async {
    log('Sending purchase to backend for plan: $productId');
    try {
      final body = {
        "receiptData": receiptData,
        "productId": productId,
        "planDuration": planDuration,
        "amount": amount,
        "discountAmount": discountAmount,
        "planId": planId,
      };

      log("Backend body: $body");
      final response =
          await inAppPurchaseRepository.verifyPurchasePlanIOS(body);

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
            "👟👟👟Error in verifyPurchasePlanIOS STATUS IS FALSE: ${response["message"]}");
      }
    } catch (e, s) {
      print("Error in verifyPurchasePlanIOS: $e");

      print("STACK Error in verifyPurchasePlanIOS: $s");
    }
  }
}

enum PurchasePlanStatus { completed, pending, failed }
