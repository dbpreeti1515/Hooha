import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

class GiftCard extends StatelessWidget {
  final String? imageUrl;
  final String? giftName;
  final String? giftPrice;
  final double? width;
  final double? height;
  final String? giftPackOf;

  const GiftCard({
    super.key,
    this.imageUrl,
    this.giftName,
    this.giftPrice,
    this.width,
    this.height,
    this.giftPackOf,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Container(
      width: width ?? mq.width * .3,
      height: height ?? mq.width * .25,
      decoration: BoxDecoration(
        color: AppColors.chatBlueGrey,
        borderRadius: BorderRadius.circular(mq.width * .035),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          giftPackOf != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 5.0),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: MySFText(
                      text: 'x$giftPackOf',
                      color: AppColors.white,
                      fontSize: AppSizer.fontSize12,
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : SizedBox.shrink(),
          Image.network(
            imageUrl ?? AppSvg.aquarius,
            width: (width ?? mq.width * .3) * 0.5,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(AppSvg.aquarius);
            },
          ),
          const SizedBox(height: 6),
          MySFText(
            text: giftName ?? '',
            color: AppColors.white,
            fontSize: AppSizer.fontSize12,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
          MySFText(
            text: '\$ $giftPrice',
            color: AppColors.white,
            fontWeight: FontWeight.w600,
            fontSize: AppSizer.fontSize16,
          ),
        ],
      ),
    );
  }
}
