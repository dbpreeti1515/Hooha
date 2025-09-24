// import 'package:flutter/material.dart';
// import 'package:hooha/utils/components/images/cache_image.dart';
// import 'package:hooha/utils/constants/app_colors.dart';
// import 'package:hooha/utils/constants/app_images.dart';
// import 'package:hooha/utils/customTexts/my_sf_text.dart';

// class ChatBubbleImage extends StatelessWidget {
//   final String imageUlr;
//   final bool isSender;
//   final String time;
//   final String? senderName;
//   final String? profileImage;
//   final String? status;

//   const ChatBubbleImage({
//     required this.imageUlr,
//     required this.isSender,
//     required this.time,
//     this.senderName,
//     this.profileImage,
//     this.status,
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;

//     if (isSender) {
//       return Padding(
//         padding: EdgeInsets.symmetric(
//           vertical: height * 0.01,
//           horizontal: width * 0.04,
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             SizedBox(width: width * 0.02),
//             Flexible(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: width * 0.04,
//                       vertical: height * 0.01,
//                     ),
//                     margin: EdgeInsets.only(top: height * 0.005),
//                     constraints: BoxConstraints(maxWidth: width * 0.75),
//                     decoration: BoxDecoration(
//                       color: AppColors.chatPink,
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(width * 0.03),
//                         bottomLeft: Radius.circular(width * 0.03),
//                         bottomRight: Radius.circular(width * 0.005),
//                         topRight: Radius.circular(width * 0.03),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         CacheImage(
//                           image: imageUlr,
//                           height: width * 0.2,
//                           width: width * 0.2,
//                           fit: BoxFit.fitWidth,
//                          emptyImage: AppImages.appLogo,
//                          emptyWidget: Image.asset(AppImages.appLogo),
//                         ),
//                         SizedBox(height: width * .02),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//                             MySFText(
//                               text: time,
//                               fontSize: width * 0.03,
//                               fontWeight: FontWeight.w500,
//                               color: AppColors.white,
//                             ),
//                             SizedBox(
//                                 width: width *
//                                     0.01), // Space between time and icon
//                             if (status == "sent")
//                               Icon(Icons.check, size: 14, color: Colors.grey),
//                             if (status == "delivered")
//                               Icon(Icons.done_all,
//                                   size: 14, color: Colors.grey),
//                             if (status == "seen")
//                               Icon(Icons.done_all,
//                                   size: 14, color: Colors.blue),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       );
//     } else {
//       return Padding(
//         padding: EdgeInsets.symmetric(
//           vertical: height * 0.01,
//           horizontal: width * 0.04,
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(width: width * 0.02),
//             Flexible(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: width * 0.04,
//                       vertical: height * 0.01,
//                     ),
//                     margin: EdgeInsets.only(top: height * 0.005),
//                     constraints: BoxConstraints(maxWidth: width * 0.75),
//                     decoration: BoxDecoration(
//                       color: AppColors.chatBlueGrey,
//                       borderRadius: BorderRadius.only(
//                         bottomLeft: Radius.circular(width * 0.03),
//                         bottomRight: Radius.circular(width * 0.03),
//                         topRight: Radius.circular(width * 0.03),
//                         topLeft: Radius.circular(width * 0.005),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         CacheImage(
//                           image: imageUlr,
//                           height: width * 0.2,
//                           width: width * 0.2,
//                           fit: BoxFit.fitWidth,
//                          emptyImage: AppImages.appLogo,
//                          emptyWidget: Image.asset(AppImages.appLogo),
//                         ),
//                         // MySFText(
//                         //   text: imageUlr,
//                         //   fontSize: width * 0.037,
//                         //   fontWeight: FontWeight.w500,
//                         //   color: AppColors.white,
//                         //   maxLines: 100,
//                         // ),
//                         SizedBox(height: width * .02),
//                         MySFText(
//                           text: time,
//                           fontSize: width * 0.03,
//                           fontWeight: FontWeight.w500,
//                           color: AppColors.white,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       );
//     }
//   }
// }
