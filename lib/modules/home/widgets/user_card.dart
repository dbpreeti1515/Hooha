import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/utils.dart';
import 'package:shimmer/shimmer.dart';

class UserCard extends StatelessWidget {
  final double height;
  final double width;
  final String? image;
  final String? zodiacImage;
  final String? zodiacSign;
  final String? name;
  final String? age;
  final bool? isLike;
  final bool? isZodiac;

  const UserCard({
    super.key,
    required this.height,
    required this.width,
    this.image,
    this.zodiacImage,
    this.zodiacSign,
    this.name,
    this.age,
    this.isLike = false,
    this.isZodiac = false,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(width * 0.05);
    final gradient = LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const [0.0, 0.29, 0.63, 1.0],
      colors: const [
        Color(0xFF5F3AFF),
        Color(0xFFFC5E9B),
        Color(0xFF5F3AFF),
        Color(0xFFFC5E9B),
      ],
    );

    final imageHeight = isLike == true ? height * 0.25 : height * 0.62;
    final cardWidth = isLike == true ? width * 0.6 : width * 0.82;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: imageHeight,
          width: cardWidth,
          decoration: isLike == true
              ? null
              : BoxDecoration(
                  borderRadius: borderRadius,
                  gradient: gradient,
                ),
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: borderRadius.subtract(
                const BorderRadius.all(Radius.circular(2)),
              ),
            ),
            child: ClipRRect(
              borderRadius: borderRadius.subtract(
                const BorderRadius.all(Radius.circular(2)),
              ),
              child: Stack(
                children: [
                  // CachedNetworkImage(
                  //   imageUrl: image ?? "",
                  //   fit: BoxFit.cover,
                  //   height: double.infinity,
                  //   width: double.infinity,
                  //   errorWidget: (context, error, stackTrace) => Image.asset(
                  //     AppImages.dummyProfile,
                  //     fit: BoxFit.fitWidth,
                  //     height: double.infinity,
                  //     width: double.infinity,
                  //   ), 
                  //   progressIndicatorBuilder: (context, url, progress) => Shimmer.fromColors(
                  //         baseColor: Colors.grey[300]!,
                  //         highlightColor: Colors.grey[400]!,
                  //         child: SizedBox(
                  //           width: double.infinity,
                  //           height: double.infinity,
                  //         ),
                  //       ),
                  // ), 
                  CacheImage(
                    image: image ?? "",
                    fit: BoxFit.cover,
                    height: double.infinity,
                    width: double.infinity,
                    errorWidget: Image.asset(
                      AppImages.dummyProfile,
                      fit: BoxFit.fitWidth,
                      height: double.infinity,
                      width: double.infinity,
                    ), 
                  ),
                  isLike == true
                      ? const SizedBox()
                      : Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.center,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.4),
                                Colors.black.withOpacity(0.7),
                                Colors.black.withOpacity(0.95),
                              ],
                            ),
                          ),
                        ),
                  if (isLike != true)
                    Positioned(
                      bottom: height * 0.05,
                      left: width * 0.05,
                      right: width * 0.05,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MySFText(
                            text: '$name, $age',
                            color: Colors.white,
                            fontSize: width * 0.055,
                            fontWeight: FontWeight.w600,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              gradient: gradient,
                            ),
                            padding: const EdgeInsets.all(1),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.03,
                                vertical: height * 0.0045,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: borderRadius.subtract(
                                  const BorderRadius.all(Radius.circular(2)),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Utils.getZodiacIcon(
                                    zodiacSign ?? '',
                                    height: height * 0.02,
                                  ),
                                  SizedBox(width: width * 0.02),
                                  MySFText(
                                    text: zodiacSign ?? '',
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width * 0.035,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (isLike != true && isZodiac == true)
                    Positioned(
                      top: height * 0.02,
                      right: width * 0.03,
                      child: SvgPicture.asset(
                        AppImages.zodiacLogo,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (isLike == true)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 4),
            child: MySFText(
              text: '$name  $age',
              color: AppColors.white,
              fontSize: width * 0.037,
              fontWeight: FontWeight.w500,
            ),
          ),
      ],
    );
  }
}
