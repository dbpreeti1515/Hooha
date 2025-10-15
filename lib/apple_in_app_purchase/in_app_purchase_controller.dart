import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../stripe/repository/stripe_repository.dart';
import '../utils/components/snackbar/app_snackbar.dart';

class IOSInAppPurchaseController extends GetxController {
  final InAppPurchase _iap = InAppPurchase.instance;

  RxBool isLoading = false.obs;
  List<ProductDetails> products = [];
  final StripeRepository stripeRepository = StripeRepository();

  final Map<String, List<String>> planFeatures = {
    "Monthly Plan": [
      "View all premium profiles",
      "Standard match preferences",
      "Video call your matches",
    ],
    "Basic Plan": [
      "View all premium profiles",
      "Standard match preferences",
      "Priority customer support",
    ],
    "Standard Plan": [
      "View all premium profiles",
      "Advanced match preferences",
      "Priority customer support",
    ],
    "Premium Plan": [
      "View all premium profiles",
      "Top priority profile boost",
      "Early access to new features & updates",
    ],
  };

  final Set<String> _kProductIds = {
    'InloveMercy_MonthlyPlan_20',   // Monthly Plan (Consumable)
    'Standard_Plan_LoveandMercy',   // Premium Plan (Non-Consumable)
    'LoveMercyPlan',                // Standard Plan (Consumable)
  };

  bool available = false;

  @override
  void onInit() {
    super.onInit();
    _initializeStore();
    _listenToPurchaseUpdates();
  }

  // Initialize the store and fetch product details
  Future<void> _initializeStore() async {
    isLoading.value = true;
    available = await _iap.isAvailable();
    if (!available) {
      isLoading.value = false;
      AppSnackBar.showToast(message: 'Store Unavailable\n In-App Purchases are not available on this device.',);
      return;
    }

    final response = await _iap.queryProductDetails(_kProductIds);
    if (response.error != null) {
      isLoading.value = false;
      AppSnackBar.showToast(message:'Error\n Failed to fetch products: ${response.error!.message}');
      return;
    }
    products = response.productDetails;
    isLoading.value = false;
  }

  // Listen to purchase updates stream
  void _listenToPurchaseUpdates() {
    _iap.purchaseStream.listen((purchases) async {
      for (var purchase in purchases) {
        await _handlePurchaseUpdate(purchase);
      }
    });
  }

  // Handle purchase update based on status
  Future<void> _handlePurchaseUpdate(PurchaseDetails purchase) async {
    switch (purchase.status) {
      case PurchaseStatus.pending:
        log("Pending purchase detected for product: ${purchase.productID}");
        break;
      case PurchaseStatus.purchased:
      case PurchaseStatus.restored:
        log("Purchase successful for product: ${purchase.productID}");
        await _verifyAndCompletePurchase(purchase);
        break;
      case PurchaseStatus.error:
        _handlePurchaseError(purchase);
        break;
      default:
        break;
    }
  }

  Future<void> _verifyAndCompletePurchase(PurchaseDetails purchase) async {
    try {
      // TODO: Add purchase verification logic with backend here

      // Complete purchase for iOS and Android
      await _iap.completePurchase(purchase);


      // Notify user
      Fluttertoast.showToast(msg:
        'Purchase Complete\n Subscription activated successfully!',
        backgroundColor: Colors.green,

      textColor: Colors.white,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
      );

      // Save purchase info to backend
      await purchasePlan(
        purchase.purchaseID ?? '',
        "duration_placeholder", // Pass actual duration as needed
        "",                     // Pass coupon code if any
        purchase.productID,
        0.0,                    // Pass actual amount paid
        "currency_placeholder", // Pass actual currency
        purchase.status.toString(),
      );

      await updatedPaymentStatus(
        purchase.purchaseID ?? '',
        purchase.transactionDate?.toString() ?? '',
        'completed',
      );
    } catch (e) {
      log('Error in verifying/completing purchase: $e');
      Fluttertoast.showToast(msg:
        'Purchase Error\n An error occurred when processing purchase. Please contact support.',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  void _handlePurchaseError(PurchaseDetails purchase) {
    log("Error with purchase: ${purchase.error}");
    if (purchase.error?.code == 'storekit_duplicate_product_object') {
      Fluttertoast.showToast(msg:
        "Payment Error\n A pending transaction exists. Please wait or complete previous purchase.",
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,
        toastLength: Toast.LENGTH_LONG,
      );
    } else {
      Fluttertoast.showToast(msg:
        'Payment Failed\n An error occurred during payment. Please try again.',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  // Start purchase flow for a given Apple product ID
  Future<void> buyAppleProduct(String productId) async {
    final product = products.firstWhere((p) => p.id == productId, orElse: () => throw Exception("Product not found"));
    final purchaseParam = PurchaseParam(productDetails: product);
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  // Public method to handle payment (iOS)
  Future<void> handleIOSPayment(String planName) async {
    try {
      isLoading.value = true;
      if (!available) await _initializeStore();

      String productId = _getProductIdFromPlan(planName);
      if (productId.isEmpty) throw Exception("Invalid plan name");

      await buyAppleProduct(productId);
    } catch (e) {
      log('Payment Error (iOS): $e');
      Fluttertoast.showToast(msg:
        'Payment Failed\n An error occurred during the payment process. Please try again.',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.BOTTOM,

      );
    } finally {
      isLoading.value = false;
    }
  }

  // Map plan names to product IDs
  String _getProductIdFromPlan(String planName) {
    switch (planName.toLowerCase()) {
      case 'monthly plan':
        return 'InloveMercy_MonthlyPlan_20';
      case 'standard plan':
        return 'LoveMercyPlan';
      case 'premium plan':
      case 'basic plan':
        return 'Standard_Plan_LoveandMercy';
      default:
        return '';
    }
  }

  // Purchase plan backend call
  Future<void> purchasePlan(
      String transactionId,
      String duration,
      String couponCode,
      String planId,
      double amount,
      String currency,
      String paymentStatus,
      ) async {
    log('Processing purchasePlan');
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

      final response = await stripeRepository.purchasePlan(body);
      log("purchasePlan response: $response");
      Fluttertoast.showToast(msg: "Plan purchased successfully!");
    } catch (e) {
      log("Error in purchasePlan: $e");
    }
  }

  // Update payment status backend call
  Future<void> updatedPaymentStatus(String paymentIntent, String transactionId, String status) async {
    log('Processing updatedPaymentStatus');
    try {
      final body = {
        "paymentIntent": paymentIntent,
        "transactionId": transactionId,
        "status": status,
      };

      final response = await stripeRepository.paymentStatus(body);
      log("paymentStatus response: $response");
      Fluttertoast.showToast(msg: "Payment status updated successfully!");
    } catch (e) {
      log("Error in paymentStatus: $e");
    }
  }
}
