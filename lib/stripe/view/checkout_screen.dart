// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooha/data/datasources/local/user_prefrence.dart';
// import 'package:hooha/stripe/controller/stripe_controller.dart';
// import 'package:hooha/utils/common/custom_app_bar.dart';
// import 'package:hooha/utils/common/custom_elevated_button.dart';
// import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';

// class CheckoutScreen extends StatelessWidget {
//   final String planName;
//   final double price;
//   final int duration;
//   final String planId;
//   final String origin;

//   CheckoutScreen({
//     super.key,
//     required this.planName,
//     required this.price,
//     required this.duration,
//     required this.planId,
//     required this.origin,
//   });

//   final StripeController stripeController = Get.put(StripeController());

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.sizeOf(context);
//     final w = size.width;
//     final h = size.height;
//     final fsTitle = w * 0.045;
//     final fsRow = w * 0.04;
//     final fsTotal = w * 0.05;
//     final radius = 12.0;

//     return PopScope(
//       onPopInvokedWithResult: (didPop, result) {
//         if (didPop) {
//           // stripeController.couponCtrl.clear();
//           stripeController.discountValue.value = 0;
//           stripeController.originalPrice.value = 0;
//           stripeController.finalPrice.value = 0;
//           context.pop();
//         }
//       },
//       child: Scaffold(
//         backgroundColor: AppColors.background,
//         appBar: CustomAppBar(
//           title: 'Checkout',
//           context: context,
//           isBackIcon: true,
//           onBackPress: () {
//             // stripeController.couponCtrl.clear();
//             stripeController.discountValue.value = 0;
//             stripeController.originalPrice.value = 0;
//             stripeController.finalPrice.value = 0;
//             context.pop();
//           },
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               MySFText(
//                 text: 'Price Details',
//                 color: Colors.white,
//                 fontSize: fsTitle,
//                 fontWeight: FontWeight.w600,
//               ),
//               SizedBox(height: h * 0.015),

//               // Coupon field with dashed border and Apply button
//               _DashedBorder(
//                 radius: radius,
//                 dashWidth: 6,
//                 dashSpace: 4,
//                 color: const Color(0xFFCCCCCC),
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: w * 0.03, vertical: h * 0.008),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: TextField(
//                           controller: stripeController.couponCtrl,
//                           decoration: InputDecoration(
//                             hintText: 'Enter Coupon',
//                             hintStyle: TextStyle(color: Colors.white),
//                             border: InputBorder.none,
//                             isDense: true,
//                           ),
//                           style: const TextStyle(color: Colors.white),
//                         ),
//                       ),
//                       SizedBox(width: w * 0.02),
//                       SizedBox(
//                         // color: Colors.white,
//                         height: h * 0.045,
//                         width: w * 0.26,
//                         child: CustomElevatedButton(
//                           text: 'Apply',
//                           onPressed: () {
//                             if (stripeController.couponCtrl.text.isNotEmpty) {
//                               stripeController.applyCoupon(
//                                   context, planId, duration);
//                             } else {
//                               AppSnackBar.showToast(
//                                   message: 'Please enter a coupon code');
//                             }
//                           },
//                           textColor: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               SizedBox(height: h * 0.02),
//               const Divider(height: 1, color: Color(0xFFECECEC)),
//               SizedBox(height: h * 0.01),

//               _row(
//                 label: 'Package Name',
//                 text: "$planName Plan",
//                 fs: fsRow,
//                 isDouble: false,
//               ),
//               _row(
//                   label: 'Duration',
//                   fs: fsRow,
//                   isDouble: false,
//                   text: "${duration.toString()} months"),
//               _row(
//                 label: 'Original Price',
//                 fs: fsRow,
//                 isDouble: true,
//                 value: stripeController.originalPrice.value == 0
//                     ? price
//                     : stripeController.originalPrice.value,
//               ),
//               Obx(() {
//                 return _row(
//                   label: 'Discount',
//                   fs: fsRow,
//                   isDouble: true,
//                   value: stripeController.discountValue.value,
//                 );
//               }),
//               SizedBox(height: h * 0.01),
//               const Divider(height: 1, color: Color(0xFFECECEC)),
//               SizedBox(height: h * 0.01),

//               Obx(() {
//                 return Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     MySFText(
//                       text: 'Total Amount',
//                       color: Colors.white,
//                       fontSize: fsRow,
//                       fontWeight: FontWeight.w600,
//                     ),
//                     MySFText(
//                       text: stripeController.finalPrice.value == 0
//                           ? _money(price)
//                           : 'S\$ ${stripeController.finalPrice.value.toStringAsFixed(2)}',
//                       color: AppColors.primary,
//                       fontSize: fsTotal,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ],
//                 );
//               }),
//             ],
//           ),
//         ),
//         bottomNavigationBar: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
//           child: CustomElevatedButton(
//             text: 'Pay Now',
//             onPressed: () {
//               print("clicked on create payment intent button");
//               final prefs = UserPreferences();
//               log("token in checkout screen ${prefs.printToken()}");
//               log(Stripe.publishableKey);
//               stripeController.createPaymentIntent(
//                   context,
//                   planId,
//                   duration,
//                   stripeController.couponCtrl.text.isNotEmpty
//                       ? stripeController.couponCtrl.text 
//                       : "",
//                   planName,
//                   origin,
//                   price);
//             },
//             textColor: Colors.white,
//             // horizontalPadding: w * 0.06,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _row(
//       {required String label,
//       required double fs,
//       bool? isDouble = true,
//       String? text,
//       double? value}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           MySFText(
//             text: label,
//             color: Colors.white,
//             fontSize: fs,
//           ),
//           isDouble == true
//               ? MySFText(
//                   text: _money(value ?? 0),
//                   color: Colors.white,
//                   fontSize: fs,
//                   fontWeight: FontWeight.w500,
//                 )
//               : MySFText(
//                   text: text ?? '',
//                   color: Colors.white,
//                   fontSize: fs,
//                   fontWeight: FontWeight.w500,
//                 ),
//         ],
//       ),
//     );
//   }

//   String _money(double v) => 'S\$ ${v.toStringAsFixed(2)}';
// }

// /// Dashed rounded rectangle wrapper (no extra package)
// class _DashedBorder extends StatelessWidget {
//   final Widget child;
//   final double radius;
//   final double dashWidth;
//   final double dashSpace;
//   final Color color;

//   const _DashedBorder({
//     required this.child,
//     this.radius = 12,
//     this.dashWidth = 6,
//     this.dashSpace = 4,
//     this.color = const Color(0xFFCCCCCC),
//   });

//   @override
//   Widget build(BuildContext context) {
//     return CustomPaint(
//       painter: _DashedRRectPainter(
//         radius: radius,
//         dashWidth: dashWidth,
//         dashSpace: dashSpace,
//         color: color,
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(radius),
//         child: child,
//       ),
//     );
//   }
// }

// class _DashedRRectPainter extends CustomPainter {
//   final double radius;
//   final double dashWidth;
//   final double dashSpace;
//   final Color color;

//   _DashedRRectPainter({
//     required this.radius,
//     required this.dashWidth,
//     required this.dashSpace,
//     required this.color,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     final rrect = RRect.fromRectAndRadius(
//       Offset.zero & size,
//       Radius.circular(radius),
//     );
//     final paint = Paint()
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5
//       ..color = color;

//     final path = Path()..addRRect(rrect);
//     final metrics = path.computeMetrics().toList();

//     for (final metric in metrics) {
//       double distance = 0.0;
//       while (distance < metric.length) {
//         final len = dashWidth;
//         canvas.drawPath(
//           metric.extractPath(distance, distance + len),
//           paint,
//         );
//         distance += dashWidth + dashSpace;
//       }
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
