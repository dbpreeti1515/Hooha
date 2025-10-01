                                                                                                                                                                           import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'dart:developer';

class StripeService {
  //  Initialize Payment Sheet with clientSecret from backend
  static Future<void> initializePaymentSheet(String clientSecret) async {
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          style: ThemeMode.system,
          merchantDisplayName: "Hooha",
        ),
      );
      log("Payment sheet initialized successfully");
    } catch (e) {
      log("Error initializing payment sheet: $e");
      throw Exception('Error initializing payment sheet: $e');
    }
  }

  //  Show Payment Sheet
  static Future<void> displayPaymentSheet() async {
    try {
      await Stripe.instance.presentPaymentSheet();
      log("Payment successful!");
    } on StripeException catch (e) {
      log('Stripe exception: $e');
      throw Exception('Payment canceled or failed: $e');
    } catch (e) {
      log('Unexpected error: $e');
      throw Exception('Unexpected error: $e');
    }
  }
}
