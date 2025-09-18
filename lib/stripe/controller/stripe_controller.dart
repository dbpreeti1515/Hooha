import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/stripe/repository/stripe_repository.dart';
import 'package:hooha/stripe/service/stripe_service.dart';
import 'package:loader_overlay/loader_overlay.dart';

class StripeController extends GetxController {
  final StripeRepository stripeRepository = StripeRepository();

  final TextEditingController couponCtrl = TextEditingController();

  var discountValue = 0.0.obs;
  var originalPrice = 0.0.obs;
  var finalPrice = 0.0.obs;
  var currency = "SGD".obs;

  // ---------------- Create payment intent ----------------
  Future<void> createPaymentIntent(
    String planId,
    int duration,
    String couponCode,
  ) async {
    try {
      print("createPaymentIntent function called");

      final body = {
        "planId": planId,
        "duration": duration,
        "couponCode": couponCode,
      };

      final response = await stripeRepository.createPaymentIntent(body);

      print("Received response: $response");

      // Expect backend to return clientSecret

      final clientSecret = response["data"]["clientSecret"];
      if (clientSecret == null || clientSecret.isEmpty) {
        throw Exception("Client secret not found in response");
      }

      // 1️⃣ Initialize Stripe Payment Sheet
      log("Initializing Payment Sheet...");
      await StripeService.initializePaymentSheet(clientSecret);
      log("Payment Sheet initialized successfully");

      // 2️⃣ Show Payment Sheet
      log("Displaying Payment Sheet...");
      await StripeService.displayPaymentSheet();
      log("Payment Sheet displayed successfully");

      Fluttertoast.showToast(msg: "Payment completed successfully!");
    } on Exception catch (e) {
      print("Error in createPaymentIntent: $e");
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  // ---------------- Apply coupon ----------------
  Future<void> applyCoupon(
    BuildContext context,
    String planId,
    int duration,
  ) async {
    context.loaderOverlay.show();
    try {
      final body = {
        "couponCode": couponCtrl.text,
        "planId": planId,
        "duration": duration,
      };

      final response = await stripeRepository.applyCoupon(body);

      print("applyCoupon Received response: $response");

      final data = response["data"];
      // if (data == null) throw Exception("No data found in response");

      discountValue.value =
          double.tryParse(data["discountValue"] ?? "0") ?? 0.0;
      originalPrice.value =
          double.tryParse(data["originalPrice"] ?? "0") ?? 0.0;
      finalPrice.value = double.tryParse(data["finalPrice"] ?? "0") ?? 0.0;
      currency.value = data["currency"] ?? "SGD";

      Fluttertoast.showToast(msg: "Coupon applied successfully!");
    } catch (e) {
      print("Error in applyCoupon: $e");
      // Fluttertoast.showToast(msg: e.toString());
    } finally {
      context.loaderOverlay.hide();
    }
  }
} 
