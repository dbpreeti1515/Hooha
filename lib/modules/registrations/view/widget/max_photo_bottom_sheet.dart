import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';

import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_sf_text.dart';
import '../../../../utils/customTexts/my_text.dart';
//
// void maxPhotoBottomSheet(BuildContext context,
//     {required String type,
//     String? reason,
//     String? message,
//     required int count,
//     String? selectedCount
//    ,required VoidCallback? onTap}) {
//   final height = MediaQuery.of(context).size.height;
//   final width = MediaQuery.of(context).size.width;
//
//   // final gradient = LinearGradient(
//   //   begin: Alignment.centerLeft,
//   //   end: Alignment.centerRight,
//   //   stops: const [0.0, 0.29, 0.63, 1.0],
//   //   colors: const [
//   //     Color(0xFF5F3AFF),
//   //     Color(0xFFFC5E9B),
//   //     Color(0xFF5F3AFF),
//   //     Color(0xFFFC5E9B),
//   //   ],
//   // );
//
//   showModalBottomSheet(
//     context: context,
//     isDismissible: false,
//     enableDrag: false,
//     backgroundColor: Colors.transparent,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
//     ),
//     builder: (BuildContext context) {
//       return SafeArea(
//         child: Container(
//           height: height * 0.8,
//           padding: EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Color(0xFF1C1C3D),
//             borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               SizedBox(height: height * 0.01),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   SvgPicture.asset(
//                     AppSvg.ic_camera,
//                     width: AppSizer.width * 0.03,
//                     height: AppSizer.height * 0.03,
//                   ),
//                   SizedBox(width: AppSizer.horizontal10),
//                   MyMarkoOneText(
//                     text: "That's a wrap!",
//                     fontSize: AppSizer.fontSize22,
//                     color: AppColors.white,
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),
//               MySFText(
//                 text: "You've added $selectedCount $type !",
//                 color: Colors.white,
//                 fontSize: AppSizer.fontSize16,
//               ),
//               MySFText(
//                 text: reason ?? "But you're more than just $count good angles.",
//                 color: Colors.white,
//                 fontSize: AppSizer.fontSize16,
//               ),
//               SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   MySFText(
//                     text: "Upgrade  ",
//                     color: AppColors.pink,
//                     fontSize: AppSizer.fontSize16,
//                     textAlign: TextAlign.center,
//                   ),
//                   MySFText(
//                     text: message ?? "to add more pics, get more matches",
//                     color: Colors.white,
//                     fontSize: AppSizer.fontSize16,
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),
//
//               const Text(
//                 'Redeem Promo Code',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               const Text(
//                 'Please note: Promo codes shown in our ads may contain a “\$” symbol '
//                     'like JUNE\$5OFF, but the App Store and Play Store do not allow '
//                     'special characters in promo codes.',
//                 style: TextStyle(fontSize: 15, height: 1.4),
//               ),
//               const SizedBox(height: 10),
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[100],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   '💡 Example:\nAdvertised Code: JUNE\$5OFF\nEnter Instead: JUNE5OFF',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                   ),
//                   onPressed: () => context.pop(),
//                   child: const Text(
//                     'Got it',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Container(
//                 width: width * 0.9,
//                 height: 50,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xFFB24BF3), Color(0xFFF666A1)],
//                     begin: Alignment.centerLeft,
//                     end: Alignment.centerRight,
//                   ),
//                   borderRadius: BorderRadius.circular(width * 0.03),
//                 ),
//                 child: ElevatedButton(
//                   onPressed: onTap,
//                   // onPressed: () {
//                     // context.pop();
//                     // context.push(AppRoutes.SUBSCRIPTION_SCREEN);
//
//                   // },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.transparent,
//                     shadowColor: Colors.transparent,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(width * 0.03),
//                     ),
//                   ),
//                   child: MySFText(
//                     text: "Tap to Upgrade and glow up your Profile",
//                     color: Colors.white,
//                     fontSize: AppSizer.fontSize16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 15),
//               CustomElevatedButton(
//                   text: "Not now, may be later!",
//                   onPressed: () {
//                     context.pop();
//                   },
//                   borderColor: AppColors.primary,
//                   buttonColor: Colors.transparent,
//                   textColor: AppColors.white,
//                   buttonWidth: width * 0.9),
//               SizedBox(height: 10),
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }
void maxPhotoBottomSheet(BuildContext context,
    {required String type,
      String? reason,
      String? message,
      required int count,
      String? selectedCount,
      required VoidCallback? onTap}) {
  final height = MediaQuery.of(context).size.height;
  final width = MediaQuery.of(context).size.width;

  showModalBottomSheet(
    context: context,
    isDismissible: false,
    enableDrag: false,
    backgroundColor: Colors.transparent,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
    ),
    builder: (BuildContext context) {
      return SafeArea(
        child: Container(
          height: height,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFF1C1C3D),
            borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
          ),
          child: SingleChildScrollView( // 👈 Added scroll
            child: Column(
             // mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppSvg.ic_camera,
                      width: AppSizer.width * 0.03,
                      height: AppSizer.height * 0.03,
                    ),
                    SizedBox(width: AppSizer.horizontal10),
                    MyMarkoOneText(
                      text: "That's a wrap!",
                      fontSize: AppSizer.fontSize22,
                      color: AppColors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                MySFText(
                  text: "You've added $selectedCount $type!",
                  color: Colors.white,
                  fontSize: AppSizer.fontSize16,
                ),
                MySFText(
                  text: reason ?? "But you're more than just $count good angles.",
                  color: Colors.white,
                  fontSize: AppSizer.fontSize16,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MySFText(
                      text: "Upgrade  ",
                      color: AppColors.pink,
                      fontSize: AppSizer.fontSize16,
                      textAlign: TextAlign.center,
                    ),
                    MySFText(
                      text: message ?? "to add more pics, get more matches",
                      color: Colors.white,
                      fontSize: AppSizer.fontSize16,
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                // 🔹 Promo Code Info Section
                const Text(
                  'Redeem Promo Code',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Please note: Promo codes shown in our ads may contain a “\$” symbol '
                      'like JUNE\$5OFF, but the App Store and Play Store do not allow '
                      'special characters in promo codes.',
                  style: TextStyle(fontSize: 15, height: 1.4, color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    '💡 Example:\nAdvertised Code: JUNE\$5OFF\nEnter Instead: JUNE5OFF',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 25),

                // 🔹 Got it Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Got it',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 🔹 Upgrade Button
                Container(
                  width: width * 0.9,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB24BF3), Color(0xFFF666A1)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(width * 0.03),
                  ),
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(width * 0.03),
                      ),
                    ),
                    child: MySFText(
                      text: "Tap to Upgrade and glow up your Profile",
                      color: Colors.white,
                      fontSize: AppSizer.fontSize16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // 🔹 "Not now" Button
                CustomElevatedButton(
                  text: "Not now, may be later!",
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  borderColor: AppColors.primary,
                  buttonColor: Colors.transparent,
                  textColor: AppColors.white,
                  buttonWidth: width * 0.9,
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      );
    },
  );
}
