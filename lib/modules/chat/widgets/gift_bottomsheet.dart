// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooha/modules/chat/controller/chat_detail_controller.dart';
// import 'package:hooha/modules/chat/models/gift_model.dart';
// import 'package:hooha/modules/chat/widgets/gift_card.dart';
// import 'package:hooha/utils/common/custom_elevated_button.dart';
// import 'package:hooha/utils/components/tab_bar/custom_tab_bar.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/constants/app_sizer.dart';
// import 'package:hooha/utils/constants/app_svg.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';

// void showGiftBottomSheet(BuildContext context) {
//   final ChatDetailController controller = Get.put(ChatDetailController());

//   var normalGifts = controller.normalGifts;
//   var surpriseGifts = controller.surpriseGifts;
//   final gradient = LinearGradient(
//     begin: Alignment.centerLeft,
//     end: Alignment.centerRight,
//     stops: const [0.0, 0.29, 0.63, 1.0],
//     colors: const [
//       Color(0xFF5F3AFF),
//       Color(0xFFFC5E9B),
//       Color(0xFF5F3AFF),
//       Color(0xFFFC5E9B),
//     ],
//   );

//   final mq = MediaQuery.of(context).size;
//   List<String> tabs = ['Gifts', 'Surprise Gift'];

//   List<Widget> tabViews = [
//     Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
//       SizedBox(
//         height: mq.height * 0.32, // set bottom sheet height
//         child: Column(
//           children: [
//             // 🔹 Gift Grid
//             Expanded(
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   childAspectRatio: 0.75,
//                   crossAxisSpacing: mq.width * 0.005,
//                   mainAxisSpacing: mq.width * 0.01,
//                   crossAxisCount: 3,
//                 ),
//                 itemCount: normalGifts.length,
//                 itemBuilder: (context, index) {
//                   var normalGift = normalGifts[index];
//                   return Obx(() {
//                     bool isSelected = controller.selectedNormalGifts!
//                         .contains(normalGift.id.toString());

//                     return Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             controller.togglePreferenceForNormal(
//                                 normalGift.id.toString());
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                               gradient: isSelected ? gradient : null,
//                               borderRadius:
//                                   BorderRadius.circular(mq.width * .035),
//                             ),
//                             padding: EdgeInsets.all(mq.width * .005),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: AppColors.chatBlueGrey,
//                                 borderRadius:
//                                     BorderRadius.circular(mq.width * .03),
//                               ),
//                               child: GiftCard(
//                                 imageUrl: normalGift.giftImage,
//                                 giftName: normalGift.giftTitle,
//                                 giftPrice: normalGift.price.toString(),
//                                 width: mq.width * 0.30,
//                                 height: mq.width * 0.35,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     );
//                   });
//                 },
//               ),
//             ),

//             Obx(() {
//               bool isSelected = controller.selectedNormalGifts!.isNotEmpty;
//               return isSelected
//                   ? CustomElevatedButton(
//                       onPressed: () {
//                         context.pop();
//                         // purchhase gift bottom sheet
//                         showModalBottomSheet(
//                           context: context,
//                           isScrollControlled: true,
//                           backgroundColor: AppColors.background,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.vertical(
//                               top: Radius.circular(20),
//                             ),
//                           ),
//                           builder: (context) {
//                             return Obx(() {
//                               final selectedItems = normalGifts
//                                   .where((gift) => controller
//                                       .selectedNormalGifts!
//                                       .contains(gift.id.toString()))
//                                   .toList();

//                               return SizedBox(
//                                 height: mq.height * 0.4,
//                                 child: Column(
//                                   children: [
//                                     SizedBox(
//                                       height: mq.height * 0.02,
//                                     ),
//                                     Container(
//                                       width: mq.width * .15,
//                                       height: mq.height * .005,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(
//                                             mq.width * .04),
//                                         color: AppColors.lightgrey,
//                                       ),
//                                     ),
//                                     SizedBox(height: mq.height * 0.02),
//                                     Row(
//                                       children: [
//                                         SizedBox(width: mq.width * 0.02),
//                                         Align(
//                                           alignment: Alignment.topLeft,
//                                           child: InkWell(
//                                             onTap: () => context.pop(),
//                                             child: Icon(
//                                               Icons.arrow_back_ios_new_rounded,
//                                               color: AppColors.white,
//                                             ),
//                                           ),
//                                         ),
//                                         SizedBox(width: mq.width * 0.23),
//                                         Align(
//                                           alignment: Alignment.topCenter,
//                                           child: MySFText(
//                                             text: 'Your Selected Gift',
//                                             color: AppColors.white,
//                                             fontWeight: FontWeight.w600,
//                                             fontSize: AppSizer.fontSize20,
//                                             textAlign: TextAlign.center,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Expanded(
//                                       child: Center(
//                                         child: Obx(() {
//                                           final selectedId = controller
//                                                   .selectedNormalGifts!
//                                                   .isNotEmpty
//                                               ? controller
//                                                   .selectedNormalGifts!.value
//                                               : null;

//                                           final selectedGift =
//                                               normalGifts.firstWhere(
//                                             (gift) =>
//                                                 gift.id.toString() ==
//                                                 selectedId,
//                                             orElse: () => NormalGifts(
//                                               id: '',
//                                               giftTitle: '',
//                                               giftImage: '',
//                                               price: 0,
//                                             ),
//                                           );

//                                           return Container(
//                                             decoration: BoxDecoration(
//                                               gradient:
//                                                   isSelected ? gradient : null,
//                                               borderRadius:
//                                                   BorderRadius.circular(
//                                                       mq.width * .035),
//                                             ),
//                                             padding:
//                                                 EdgeInsets.all(mq.width * .005),
//                                             child: GiftCard(
//                                               imageUrl: selectedGift.giftImage,
//                                               giftName: selectedGift.giftTitle,
//                                               giftPrice:
//                                                   selectedGift.price.toString(),
//                                               width: mq.width * 0.35,
//                                               height: mq.width * 0.35,
//                                             ),
//                                           );
//                                         }),
//                                       ),
//                                     ),
//                                     ReusableButton(
//                                       onTap: controller.giftPurchased.value
//                                           ? () {
//                                               // Send Gift
//                                               context.pop();
//                                               controller.giftPurchased.value =
//                                                   false;
//                                             }
//                                           : () {
//                                               // purchase gift
//                                               final selectedGift =
//                                                   selectedItems.first;
//                                               controller.purchaseGift(
//                                                   context,
//                                                   selectedGift.id,
//                                                   selectedGift.price);

//                                               print(
//                                                   "Purchasing gifts: ${selectedGift.id} and ${selectedGift.price}");
//                                             },
//                                       text: controller.giftPurchased.value
//                                           ? "Send"
//                                           : controller.isLoading.value ? "Loading..." : "Proceed to Purchase",
//                                       backgroundColor: AppColors.primary,
//                                       textColor: AppColors.white,
//                                       width: mq.width * .75,
//                                       height: mq.width * .15,
//                                     ),
//                                     SizedBox(height: mq.height * .02)
//                                   ],
//                                 ),
//                               );
//                             });
//                           },
//                         );
//                       },
//                       text: 'Select Gift',
//                       buttonColor: AppColors.primary,
//                       textColor: AppColors.white,
//                       buttonWidth: mq.width * .9,
//                     )
//                   : const SizedBox.shrink();
//             }),
//           ],
//         ),
//       ),
//     ]),

//     // Surprise Gift Ui
//     Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
//       Align(
//         alignment: Alignment.topRight,
//         child: Container(
//           width: mq.width * .35,
//           padding: EdgeInsets.all(mq.width * .01),
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             color: AppColors.chatBlueGrey,
//             borderRadius: BorderRadius.circular(mq.width * .015),
//           ),
//           child: MySFText(
//             text: "Boxes Left : 00",
//             color: AppColors.white,
//           ),
//         ),
//       ),
//       SizedBox(height: mq.height * .04),
//       Obx(() {
//         final isGiftBuy = controller.isBuyGift.value;
//         return isGiftBuy
//             ? SizedBox(
//                 height: mq.height * 0.253, // set bottom sheet height
//                 child: Column(
//                   children: [
//                     // 🔹 Gift Grid
//                     Expanded(
//                       child: GridView.builder(
//                         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                           childAspectRatio: 0.78,
//                           crossAxisSpacing: mq.width * 0.02,
//                           mainAxisSpacing: mq.width * 0.02,
//                           crossAxisCount: 3,
//                         ),
//                         itemCount: surpriseGifts.length,
//                         itemBuilder: (context, index) {
//                           var surpriseGift = surpriseGifts[index];
//                           return Obx(() {
//                             bool isSelected =
//                                 controller.selectedSuperGift?.value ==
//                                     surpriseGift.id.toString();
//                             return Column(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     controller.togglePreferenceForSuper(
//                                         surpriseGift.id.toString());
//                                   },
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       gradient: isSelected ? gradient : null,
//                                       borderRadius: BorderRadius.circular(
//                                           mq.width * .035),
//                                     ),
//                                     padding: EdgeInsets.all(mq.width * .005),
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         color: AppColors.chatBlueGrey,
//                                         borderRadius: BorderRadius.circular(
//                                             mq.width * .03),
//                                       ),
//                                       child: GiftCard(
//                                         imageUrl: surpriseGift.giftImage,
//                                         giftName: surpriseGift.giftTitle,
//                                         giftPrice:
//                                             surpriseGift.price.toString(),
//                                         giftPackOf:
//                                             surpriseGift.giftPackOf.toString(),
//                                         width: mq.width * 0.28,
//                                         height: mq.width * 0.35,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             );
//                           });
//                         },
//                       ),
//                     ),

//                     // 🔹 Button at bottom
//                     Obx(() {
//                       bool isSelected =
//                           controller.selectedSuperGift?.value.isNotEmpty ??
//                               false;

//                       final selectGift = surpriseGifts.firstWhere(
//                         (gift) =>
//                             gift.id.toString() ==
//                             controller.selectedSuperGift?.value,
//                         orElse: () => SurpriseGifts(
//                           id: '',
//                           giftTitle: '',
//                           giftImage: '',
//                           price: 0,
//                           giftPackOf: 0,
//                         ),
//                       );

//                       return ReusableButton(
//                         text: isSelected && selectGift.id!.isNotEmpty
//                             ? controller.giftPurchased.value
//                                 ? 'Send'
//                                 : "Buy ${selectGift.giftPackOf} Boxes"
//                             : "Select a surprise Box",
//                         onTap: isSelected
//                             ? controller.giftPurchased.value
//                                 ? () {
//                                     // send button pressed
//                                     context.pop();
//                                     controller.giftPurchased.value = false;
//                                   }
//                                 : () {
//                                     // purchase button pressed
//                                     controller.purchaseGift(context,
//                                         selectGift.id, selectGift.price);
//                                   }
//                             : () {},
//                         backgroundColor: isSelected
//                             ? AppColors.primary
//                             : AppColors.lightgrey,
//                         borderRadius: mq.width * .04,
//                         textColor: AppColors.white,
//                         width: mq.width * .9,
//                         height: mq.width * .15,
//                       );
//                     })
//                   ],
//                 ),
//               )
//             : Column(
//                 children: [
//                   Container(
//                     width: mq.width * .27,
//                     height: mq.width * .28,
//                     padding: EdgeInsets.all(mq.width * .025),
//                     decoration: BoxDecoration(
//                       color: AppColors.chatBlueGrey,
//                       borderRadius: BorderRadius.circular(mq.width * .035),
//                     ),
//                     child: SvgPicture.asset(
//                       AppSvg.giftBox,
//                       width: (mq.width * .3) * 0.5,
//                       fit: BoxFit.contain,
//                     ),
//                   ),
//                   SizedBox(height: mq.height * .03),
//                   CustomElevatedButton(
//                     text: 'Buy Gift',
//                     onPressed: () {
//                       controller.isBuyGift.value = true;
//                     },
//                     buttonColor: AppColors.primary,
//                     borderRadius: mq.width * .04,
//                     textColor: AppColors.white,
//                     buttonWidth: mq.width * .8,
//                   )
//                 ],
//               );
//       })
//     ])
//   ];

//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: AppColors.background,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(
//         top: Radius.circular(mq.width * .075),
//       ),
//     ),
//     builder: (context) {
//       return Container(
//         height: mq.height * .45,
//         padding: EdgeInsets.all(mq.width * .04),
//         child: Column(
//           children: [
//             Container(
//               width: mq.width * .15,
//               height: mq.height * .005,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(mq.width * .04),
//                 color: AppColors.lightgrey,
//               ),
//             ),
//             SizedBox(height: mq.height * .02),

//             // Tab bar
//             Expanded(
//               child: CustomTabBar(
//                 tabs: tabs,
//                 tabViews: tabViews,
//               ),
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }
