import 'dart:convert';

import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'dart:async';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AndroidInAppPurchaseController extends GetxController {
  final RxBool isAvailable = false.obs;
  final RxList<ProductDetails> products = <ProductDetails>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isPurchasing = false.obs;
  final RxBool isSubscribed = false.obs;  // Tracks user subscription status (update from backend)

  // IAP instance
  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  // Your subscription IDs from Play Console
  final Set<String> _productIds = {'premium_monthly'};  // Add more like 'premium_yearly'

  @override
  void onInit() {
    super.onInit();
    initialize();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    //_iap.dispose();
    super.onClose();
  }

  /// Step 2.1: Initialize IAP and fetch products
  Future<void> initialize() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Check if IAP is available
      final bool available = await _iap.isAvailable();
      if (!available) {
        errorMessage.value = 'In-app purchases are not available.';
        isLoading.value = false;
        return;
      }
      isAvailable.value = true;

      // Fetch products
      await _fetchProducts();

      // Listen for purchase updates (handles initial, renewals via restore, etc.)
      _subscription = _iap.purchaseStream.listen(_handlePurchases, onDone: () => _subscription?.cancel());
    } catch (e) {
      errorMessage.value = 'Initialization failed: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Step 2.2: Fetch subscription products
  Future<void> _fetchProducts() async {
    final ProductDetailsResponse response = await _iap.queryProductDetails(_productIds);
    if (response.error == null) {
      products.assignAll(response.productDetails);
    } else {
      errorMessage.value = 'Failed to fetch products: ${response.error!.message}';
    }
  }

  /// Step 2.3: Initiate purchase
  Future<void> buySubscription(ProductDetails product) async {
    if (!isAvailable.value) {
      errorMessage.value = 'IAP not available.';
      return;
    }

    try {
      isPurchasing.value = true;
      final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);  // Subscriptions are non-consumable
    } catch (e) {
      errorMessage.value = 'Purchase failed: $e';
    } finally {
      isPurchasing.value = false;
    }
  }

  /// Step 2.4: Handle incoming purchases (purchased, restored, errors)
  void _handlePurchases(List<PurchaseDetails> purchaseDetailsList) {
    for (final PurchaseDetails purchase in purchaseDetailsList) {
      if (purchase.status == PurchaseStatus.pending) {
        // Show loading (handled via isPurchasing)
      } else if (purchase.status == PurchaseStatus.error) {
        errorMessage.value = 'Purchase error: ${purchase.error!.message}';
      } else if (purchase.status == PurchaseStatus.purchased || purchase.status == PurchaseStatus.restored) {
        _verifyAndDeliver(purchase);
      }
    }
  }

  /// Step 2.5: Verify purchase with backend and deliver (unlock features)
  Future<void> _verifyAndDeliver(PurchaseDetails purchase) async {
    try {
      // Send to backend for verification (includes token for Google API check)
      final response = await http.post(
        Uri.parse('https://your-backend.com/verify-purchase'),  // Replace with your endpoint
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'token': purchase.verificationData.serverVerificationData,
          'productId': purchase.productID,
          'userId': 'user123',  // Replace with actual user ID (e.g., from auth)
          'packageName': 'com.yourapp.example',  // Your app's bundle ID
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success']) {
          isSubscribed.value = true;  // Unlock premium features
          // Optional: Save locally (e.g., shared_preferences) or update app state
          Get.snackbar('Success', 'Subscription activated! Expires: ${data['expiresAt']}');
        } else {
          errorMessage.value = 'Verification failed.';
        }
      } else {
        errorMessage.value = 'Backend verification error.';
      }

      // Acknowledge purchase to prevent refunds (required!)
      await _iap.completePurchase(purchase);
    } catch (e) {
      errorMessage.value = 'Delivery failed: $e';
    }
  }

  /// Step 2.6: Restore purchases (for reinstalls; auto-renewals will show as active)
  Future<void> restorePurchases() async {
    try {
      isLoading.value = true;
      await _iap.restorePurchases();
      // Restored purchases trigger _handlePurchases via stream
    } catch (e) {
      errorMessage.value = 'Restore failed: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Step 2.7: Refresh products (e.g., after price changes)
  void refreshProducts() => _fetchProducts();
}