// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
// import 'package:hooha/routes/app_pages.dart';
// import 'package:hooha/stripe/repository/stripe_repository.dart';
// import 'package:hooha/stripe/service/stripe_service.dart';
// import 'package:hooha/utils/constants/app_images.dart';
// import 'package:loader_overlay/loader_overlay.dart';
// import '../../utils/components/dialogue/alert_dialogue.dart';
//
// class StripeController extends GetxController {
//   final StripeRepository stripeRepository = StripeRepository();
//   final TextEditingController couponCtrl = TextEditingController();
//
//   final ChatDetailController chatDetailController =
//       Get.put(ChatDetailController());
//
//   Map<String, dynamic>? paymentIntent;
//
//   var discountValue = 0.0.obs;
//   var originalPrice = 0.0.obs;
//   var finalPrice = 0.0.obs;
//   var currency = "SGD".obs;
//
//   // ---------------- Create payment intent ----------------
//   Future<void> createPaymentIntent(
//     BuildContext context,
//     String planId,
//     int duration,
//     String couponCode,
//     String planName,
//     String origin,
//     double price,
//   ) async {
//     context.loaderOverlay.show();
//     try {
//       print("createPaymentIntent function called");
//
//
//     originalPrice.value = price;
//     finalPrice.value = price - discountValue.value;
//
//       final body = {
//         "planId": planId,
//         "duration": duration,
//         "couponCode": couponCode,
//       };
//
//       final response = await stripeRepository.createPaymentIntent(body);
//
//       print("Received response: $response");
//
//       final clientSecret = response["data"]["clientSecret"];
//       final paymentIntentId = response["data"]["paymentIntent"];
//
//       if (clientSecret == null || clientSecret.isEmpty) {
//         throw Exception("Client secret not found in response");
//       }
//
//       // 1️⃣ Initialize Stripe Payment Sheet
//       log("Initializing Payment Sheet...");
//       await StripeService.initializePaymentSheet(clientSecret);
//       log("Payment Sheet initialized successfully");
//
//       context.loaderOverlay.hide();
//
//       // 2️⃣ Show Payment Sheet
//       log("Displaying Payment Sheet...");
//       await StripeService.displayPaymentSheet();
//       log("Payment Sheet displayed successfully");
//
//       // 4. After successful payment sheet, retrieve the PaymentIntent status
//       final retrieved =
//           await Stripe.instance.retrievePaymentIntent(clientSecret);
//       final String status = retrieved
//           .status.name; // e.g. "succeeded", "requires_payment_method", etc.
//       final transactionId = retrieved.paymentMethodId; // this is Id
//
//       log("Stripe paymentIntent status: $status");
//       log("Stripe transactionId: $transactionId");
//
//       String purchaseStatus = '';
//       String paymentStatus = '';
//
//     enum PurchaseStatus {
//     pending,
//
//     purchased,
//
//     error,
//
//     restored,
//
//     canceled,
//     }
//
//       // Handle singular/plural for duration string
//       String durationString;
//       if (duration == 1) {
//         durationString = "1 month";
//       } else {
//         durationString = "$duration months";
//       }
//
//       if (status == "Succeeded") {
//         log("status sucess run**********************************: $status");
//         purchaseStatus = PurchasePlanStatus.completed.name;
//         paymentStatus = PaymentStatus.succeeded.name;
//         await purchasePlan(
//             transactionId ?? '',
//             durationString,
//             couponCode,
//             planId,
//             finalPrice.value == 0 ? originalPrice.value : finalPrice.value,
//             currency.value,
//             purchaseStatus);
//         context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
//           "payment":
//               finalPrice.value == 0 ? originalPrice.value : finalPrice.value,
//           "plan": planName,
//           "origin": origin,
//         });
//       } else if (status == "RequiresPaymentMethod") {
//         log("status requires payment method run**********************************: $status");
//         purchaseStatus = PurchasePlanStatus.pending.name;
//         paymentStatus = PaymentStatus.requires_payment_method.name;
//       } else if (status == "Canceled") {
//         log("status canceled run**********************************: $status");
//         purchaseStatus = PurchasePlanStatus.failed.name;
//         paymentStatus = PaymentStatus.canceled.name;
//       } else if (status == "Processing") {
//         log("status processing run**********************************: $status");
//         purchaseStatus = PurchasePlanStatus.pending.name;
//         purchaseStatus = PaymentStatus.processing.name;
//       } else if (status == "Unknown") {
//         log("status unknown run**********************************: $status");
//         purchaseStatus = PurchasePlanStatus.failed.name;
//         paymentStatus = PaymentStatus.failed.name;
//       }
//
//       // Handle singular/plural for duration string
//       // String durationString;
//       // if (duration == 1) {
//       //   durationString = "1 month";
//       // } else {
//       //   durationString = "$duration months";
//       // }
//
//       // If successful → call purchase API
//       // await purchasePlan(
//       //     transactionId ?? '',
//       //     durationString,
//       //     couponCode,
//       //     planId,
//       //     finalPrice.value == 0 ? originalPrice.value : finalPrice.value,
//       //     currency.value,
//       //     purchaseStatus);
//
//       // Update payment status API
//       await updatedPaymentStatus(
//           paymentIntentId, transactionId ?? '', paymentStatus);
//
//       log("purchaseStatus: $purchaseStatus");
//       log("paymentStatus: $paymentStatus");
//
//       // context.go(AppRoutes.PAYMENT_SUCCESS_SCREEN, extra: {
//       //   "payment": finalPrice.value,
//       //   "plan": planName,
//       //   "origin": "profile",
//       // });
//     } catch (e) {
//       print("Error in createPaymentIntent: $e");
//       // Fluttertoast.showToast(msg: e.toString());
//     } finally {
//       log("Function run till this time");
//       context.loaderOverlay.hide();
//     }
//   }
//
//   // ---------------- Apply coupon ----------------
//   Future<void> applyCoupon(
//     BuildContext context,
//     String planId,
//     int duration,
//   ) async {
//     context.loaderOverlay.show();
//     try {
//       final body = {
//         "couponCode": couponCtrl.text,
//         "planId": planId,
//         "duration": duration,
//       };
//
//       final response = await stripeRepository.applyCoupon(body);
//
//       print("applyCoupon Received response: $response");
//
//       final data = response["data"];
//
//       discountValue.value =
//           double.tryParse(data["discountValue"] ?? "0") ?? 0.0;
//       originalPrice.value =
//           double.tryParse(data["originalPrice"] ?? "0") ?? 0.0;
//       finalPrice.value = double.tryParse(data["finalPrice"] ?? "0") ?? 0.0;
//       currency.value = data["currency"] ?? "SGD";
//
//       Fluttertoast.showToast(msg: "Coupon applied successfully!");
//     } catch (e) {
//       print("Error in applyCoupon: $e");
//       // Fluttertoast.showToast(msg: e.toString());
//     } finally {
//       context.loaderOverlay.hide();
//     }
//   }
//
//   // ---------------- Purchase Plan ----------------
//   Future<void> purchasePlan(
//     String transactionId,
//     String duration,
//     String couponCode,
//     String planId,
//     double amount,
//     String currency,
//     String paymentStatus,
//   ) async {
//     log('-----------process is now in purchase plan');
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
//       final response = await stripeRepository.purchasePlan(body);
//
//       print("purchasePlan Received response: $response");
//
//       // final data = response["data"];
//       Fluttertoast.showToast(msg: "Plan purchased successfully!");
//     } catch (e) {
//       print("Error in purchasePlan: $e");
//     }
//   }
//
//   // ---------------- Payment Plan ----------------
//   Future<void> updatedPaymentStatus(
//     String paymentIntent,
//     String transactionId,
//     String status,
//   ) async {
//     log('process is now in payment status-----------');
//     try {
//       final body = {
//         "paymentIntent": paymentIntent,
//         "transactionId": transactionId,
//         "status": status,
//       };
//
//       final response = await stripeRepository.paymentStatus(body);
//
//       print("--------> paymentStatus Received response: $response");
//
//       Fluttertoast.showToast(msg: "Payment status updated successfully!");
//     } catch (e) {
//       print("Error in paymentStatus: $e");
//     }
//   }
//
//   // ---------------- Buy Gift ----------------
//   Future<void> buyGift(
//     BuildContext context,
//     int amount,
//     String giftId,
//   ) async {
//     print("process in buy gift");
//     try {
//       context.loaderOverlay.show();
//       paymentIntent = await StripeService.createPaymentIntent(amount, 'SGD');
//
//       if (paymentIntent == null) {
//         throw Exception("Failed to create payment intent");
//       }
//
//       final clientSecret = paymentIntent!['client_secret'];
//       await StripeService.initializePaymentSheetFromFrontend(paymentIntent!);
//
//       print('..... loader is hide .....');
//       context.loaderOverlay.hide();
//
//       await StripeService.displayPaymentSheet();
//
//       // Retrieve the PaymentIntent status from Stripe
//       final retrieved =
//           await Stripe.instance.retrievePaymentIntent(clientSecret);
//       final String status = retrieved.status.name;
//       final transactionId = retrieved.paymentMethodId;
//
//       log("Stripe paymentIntent status: $status");
//       log("Stripe transactionId: $transactionId");
//
//       String purchaseStatus = '';
//
//       if (status == "Succeeded") {
//         purchaseStatus = PurchasePlanStatus.completed.name;
//
//         await chatDetailController.purchaseGift(
//             context, giftId, amount, transactionId ?? '', purchaseStatus);
//       } else if (status == "RequiresPaymentMethod") {
//         purchaseStatus = PurchasePlanStatus.pending.name;
//       } else if (status == "Canceled") {
//         purchaseStatus = PurchasePlanStatus.failed.name;
//       } else if (status == "Processing") {
//         purchaseStatus = PurchasePlanStatus.pending.name;
//       } else if (status == "Unknown") {
//         purchaseStatus = PurchasePlanStatus.failed.name;
//       }
//
//       log("purchaseStatus: $purchaseStatus");
//     } catch (e) {
//       print("Error in buyGift: $e");
//     } finally {
//       context.loaderOverlay.hide();
//     }
//   }
//
//   // ----------------- Boost Profile -----------------
//   Future<void> boostProfile(
//     BuildContext context,
//     int amount,
//   ) async {
//     try {
//       context.loaderOverlay.show();
//       paymentIntent = await StripeService.createPaymentIntent(amount, 'SGD');
//       if (paymentIntent == null) {
//         throw Exception("Failed to create payment intent");
//       }
//
//       final clientSecret = paymentIntent!['client_secret'];
//       await StripeService.initializePaymentSheetFromFrontend(paymentIntent!);
//
//       print('..... loader is hide .....');
//       context.loaderOverlay.hide();
//
//       await StripeService.displayPaymentSheet();
//
//       // Retrieve the PaymentIntent status from Stripe
//       final retrieved =
//           await Stripe.instance.retrievePaymentIntent(clientSecret);
//       final String status = retrieved.status.name;
//       final transactionId = retrieved.paymentMethodId;
//
//       log("Stripe paymentIntent status: $status");
//       log("Stripe transactionId: $transactionId");
//
//       String purchaseStatus = '';
//
//       if (status == "Succeeded") {
//         purchaseStatus = PurchasePlanStatus.completed.name;
//
//         final body = {
//           "transactionId": transactionId ?? '',
//           "amount": amount,
//           "currency": "SGD",
//           "paymentStatus": purchaseStatus
//         };
//
//         log("boostProfile ----> body: $body");
//
//         final response = await stripeRepository.boostProfile(body);
//
//         if (response["status"] == true) {
//           context.pop();
//           AlertMessege.congratulationsDialogue(
//             context,
//             imageIcon: AppImages.membershipIcon,
//             title: "Congratulations",
//             message: "Your profile has been boosted successfully!",
//             cancelTap: () {
//               context.pop();
//             },
//             buttonText: "Continue",
//           );
//         } else {
//           context.pop();
//           Fluttertoast.showToast(msg: "Profile boosted failed!");
//         }
//         print("boostProfile Received response: $response");
//       } else if (status == "RequiresPaymentMethod") {
//         purchaseStatus = PurchasePlanStatus.pending.name;
//       } else if (status == "Canceled") {
//         purchaseStatus = PurchasePlanStatus.failed.name;
//       } else if (status == "Processing") {
//         purchaseStatus = PurchasePlanStatus.pending.name;
//       } else if (status == "Unknown") {
//         purchaseStatus = PurchasePlanStatus.failed.name;
//       }
//
//       log("purchaseStatus: $purchaseStatus");
//
//       // Only call boostProfile API if payment succeeded
//       // if (status == "Succeeded") {
//
//       // } else {
//       //   Fluttertoast.showToast(msg: "Payment failed or was canceled");
//       // }
//     } catch (e) {
//       print("Error in boostProfile: $e");
//     } finally {
//       context.loaderOverlay.hide();
//     }
//   }
// }
//
// // Purchase plan enums
// enum PaymentStatus {
//   succeeded,
//   processing,
//   failed,
//   requires_payment_method,
//   canceled
// }
//
// // Payment status enums
// enum PurchasePlanStatus {
//   completed,
//   pending,
//   failed,
// }
