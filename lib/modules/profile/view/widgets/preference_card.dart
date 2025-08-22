import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/utils.dart';

class PreferenceCard extends StatelessWidget {
  final String? imageUrl;
  final String? title;
  const PreferenceCard({super.key, this.imageUrl, this.title});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          width: mq.width * .25,
          height: mq.width * .18,
          decoration: BoxDecoration(
              color: AppColors.white.withAlpha((.1 * 255).round()),
              borderRadius: BorderRadius.circular(mq.width * .025)),
          child: imageUrl != null
              ? SvgPicture.asset(
                  imageUrl.toString(),
                  height: mq.width * 0.093,
                  width: mq.width * 0.093,
                  fit: BoxFit.scaleDown,
                )
              : Utils.getZodiacIcon(
                  title ?? '',
                  height: mq.width * 0.093,
                  width: mq.width * 0.093,
                ),
        ),
        SizedBox(height: mq.height * 0.01),
        MySFText(
          text: title ?? '',
          color: AppColors.white,
          fontWeight: FontWeight.w500,
          fontSize: AppSizer.fontSize16,
        ),
      ],
    );
  }
}

class HobbiesContainer extends StatelessWidget {
  final String text;
  const HobbiesContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppSizer.width * 0.04, vertical: AppSizer.height * 0.01),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(mq.width * .05),
        border: Border.all(
          color: AppColors.white,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          MySFText(
            text: text,
            color: AppColors.white,
            fontSize: AppSizer.fontSize14, // Dynamically adjusting font size
          ),
        ],
      ),
    );
  }
}
