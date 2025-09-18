// import 'package:get/get.dart';
// import 'package:hooha/stripe/repository/stripe_repository.dart';
// import 'package:hooha/stripe/service/stripe_service.dart';

// class StripeController extends GetxController {
//   final StripeRepository stripeRepository = StripeRepository();

//   Future<void> createPaymentIntent(
//     String planId,
//     int duration,
//     String couponCode,
//   ) async {
//     try {
//       final body = {
//         "planId": planId,
//         "duration": duration,
//         "couponCode": couponCode,
//       };

//       final response = await stripeRepository.createPaymentIntent(body);

//       // Expect backend to return clientSecret
//       final clientSecret = response["clientSecret"];
//       if (clientSecret == null || clientSecret.isEmpty) {
//         throw Exception("Client secret not found in response");
//       }

//       // 1️⃣ Initialize Stripe Payment Sheet
//       await StripeService.initializePaymentSheet(clientSecret);

//       // 2️⃣ Show Payment Sheet
//       await StripeService.displayPaymentSheet();

//       Get.snackbar("Success", "Payment completed successfully!");
//     } on Exception catch (e) {
//       Get.snackbar("Payment Failed", e.toString());
//     }
//   }
// }
