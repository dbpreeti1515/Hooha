import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_sf_text.dart';
import '../../../../utils/customTexts/my_text.dart';

void maxPhotoBottomSheet(BuildContext context,
    {required String type,
    String? reason,
    String? message,
    required int count,
    String? selectedCount,
    required VoidCallback? onTap,
    required VoidCallback? gotItOnTap,
    }) {
  final height = MediaQuery.of(context).size.height;
  final width = MediaQuery.of(context).size.width;

  showModalBottomSheet(
    context: context,
    isDismissible: false,
    isScrollControlled: true,
    enableDrag: false,
    backgroundColor: Colors.transparent,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
    ),
    builder: (BuildContext context) {
      return SafeArea(
        child: Container(
          height: height * .8,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFF1C1C3D),
            borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                  text:
                      reason ?? "But you're more than just $count good angles.",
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
                Align(
                  alignment: Alignment.centerLeft,
                  child: MySFText(
                    text: 'Redeem Promo Code *',
                    fontSize: AppSizer.fontSize20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.pink,
                  ),
                ),
                const SizedBox(height: 10),

                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(width * 0.02),
                  width: width * 0.9,
                  decoration: BoxDecoration(
                      color: AppColors.chatBlueGrey,
                      border: Border.all(
                          width: width * 0.001, color: AppColors.pink),
                      borderRadius: BorderRadius.circular(width * .025)),
                  child: MySFText(
                    text:
                        'Please note: Promo codes shown in our ads may contain a “\$” symbol '
                        'like JUNE\$5OFF, but the App Store and Play Store do not allow '
                        'special characters in promo codes.\n'
                        '💡 Example :\nAdvertised Code: TUNE\$5OFF\nEnter Instead: TUNE5OFF',
                    fontSize: AppSizer.fontSize14,
                    color: AppColors.white,
                    textAlign: TextAlign.start,
                    maxLines: 7,
                  ),
                ),
                // Container(
                //   padding: const EdgeInsets.all(12),
                //   decoration: BoxDecoration(
                //     color: Colors.white10,
                //     borderRadius: BorderRadius.circular(12),
                //   ),
                //   child: const Text(
                //     '💡 Example:\nAdvertised Code: JUNE\$5OFF\nEnter Instead: JUNE5OFF',
                //     style: TextStyle(
                //         fontSize: 16,
                //         fontWeight: FontWeight.w500,
                //         color: Colors.white),
                //   ),
                // ),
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
                    onPressed: gotItOnTap,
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
