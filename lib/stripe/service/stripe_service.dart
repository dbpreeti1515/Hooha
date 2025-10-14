// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';
// import 'dart:developer';

// import 'package:http/http.dart' as http;

// class StripeService {
//   // Payment Directly from frontend
//   static String get stripePublishableKey =>
//       dotenv.env['STRIPE_PUBLISHABLE_KEY']!;

//   static String get stripeSecretKey => dotenv.env['STRIPE_SECRET_KEY']!;

//   static Map<String, dynamic>? paymentIntent;

//   // Initialize Stripe
//   static Future<void> initializeStripe() async {
//     Stripe.publishableKey = stripePublishableKey;
//     await Stripe.instance.applySettings();
//   }

//   static Future<Map<String, dynamic>?> createPaymentIntent(
//       int amount, String currency) async {
//     try {
//       int convertedAmount = _calculateAmount(amount, currency);
//       log("Stripe Publishable Key: ${Stripe.publishableKey}");

//       //Request body
//       Map<String, dynamic> body = {
//         'amount': convertedAmount.toString(),
//         'currency': currency,
//       };

//       //Make post request to Stripe
//       var response = await http.post(
//         Uri.parse('https://api.stripe.com/v1/payment_intents'),
//         headers: {
//           'Authorization': 'Bearer $stripeSecretKey',
//           'Content-Type': 'application/x-www-form-urlencoded'
//         },
//         body: body,
//       );

//       if (response.statusCode == 200) {
//         Map<String, dynamic> responseData = json.decode(response.body);
//         log("........Payment Intent created: ${responseData}");
//         return responseData;
//       } else {
//         log("Error creating payment intent: ${response.body}");
//         return null;
//       }
//     } catch (err) {
//       log("Error creating payment intent: $err");
//       throw Exception(err.toString());
//     }
//   }

//   //  Initialize Payment Sheet with clientSecret from backend
//   static Future<void> initializePaymentSheet(String clientSecret) async {
//     try {
//       await Stripe.instance.initPaymentSheet(
//         paymentSheetParameters: SetupPaymentSheetParameters(
//           paymentIntentClientSecret: clientSecret,
//           style: ThemeMode.system,
//           merchantDisplayName: "Hooha",
//         ),
//       );
//       log("Payment sheet initialized successfully");
//     } catch (e) {
//       log("Error initializing payment sheet: $e");
//       throw Exception('Error initializing payment sheet: $e');
//     }
//   }

//   // Payment sheet from frontend
//   static Future<void> initializePaymentSheetFromFrontend(
//       Map<String, dynamic> paymentIntentData) async {
//     try {
//       await Stripe.instance.initPaymentSheet(
//         paymentSheetParameters: SetupPaymentSheetParameters(
//           paymentIntentClientSecret: paymentIntentData['client_secret'],
//           style: ThemeMode.system,
//           merchantDisplayName: "Hooha",
//         ),
//       );
//       print("Payment sheet initialized successfully");
//     } catch (e) {
//       print("Error initializing payment sheet: $e");
//       throw Exception('Error initializing payment sheet: $e');
//     }
//   }

//   //  Show Payment Sheet
//   static Future<void> displayPaymentSheet() async {
//     try {
//       await Stripe.instance.presentPaymentSheet();
//       paymentIntent = null;
//       log("Payment successful!");
//     } on StripeException catch (e) {
//       log('Stripe exception: $e');
//       throw Exception('Payment canceled or failed: $e');
//     } catch (e) {
//       log('Unexpected error: $e');
//       throw Exception('Unexpected error: $e');
//     }
//   }

//   /// ✅ Helper function to convert into smallest currency unit
//   static int _calculateAmount(int amount, String currency) {
//     // For currencies like JPY, amounts are already in whole units (no decimals)
//     final noDecimalCurrencies = ['JPY', 'KRW'];

//     if (noDecimalCurrencies.contains(currency.toUpperCase())) {
//       return amount;
//     } else {
//       return amount * 100; // Convert to cents
//     }
//   }
// }
