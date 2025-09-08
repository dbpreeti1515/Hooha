import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:shimmer/shimmer.dart';

class CacheImage extends StatelessWidget {
  const CacheImage({
    super.key,
    required this.image,
    this.isNetworkImage = true,
    this.width = 56,
    this.height = 56,
    this.fit = BoxFit.cover,
    this.onDoubleTap,
    this.errorWidget,
    this.emptyImage,
    this.emptyWidget,
    this.progressIndicatorBuilder,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final double width;
  final double height;
  final VoidCallback? onDoubleTap;
  final Widget? errorWidget;
  final String? emptyImage;
  final Widget? emptyWidget;
  final ProgressIndicatorBuilder? progressIndicatorBuilder;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onDoubleTap ?? () {},
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        child: isNetworkImage
            ? CachedNetworkImage(
                height: height,
                fit: fit,
                imageUrl: image,
                filterQuality: FilterQuality.high,
                progressIndicatorBuilder: progressIndicatorBuilder ??
                    (context, url, progress) => Shimmer.fromColors(
                          baseColor: AppColors.chatBlueGrey,
                          highlightColor: AppColors.chatBlueGrey,
                          child: Container(
                            width: width,
                            height: height,
                            decoration: BoxDecoration(
                              color: AppColors.chatBlueGrey,
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                        ),
                errorListener: (value) =>
                    SvgPicture.asset(AppImages.dummyProfile),
                errorWidget: (_, __, ___) =>
                    errorWidget ?? Image.asset(AppImages.dummyProfile),
                // const Icon(Icons.error),
              )
            : emptyWidget ??
                Image(
                  fit: fit,
                  image: AssetImage(emptyImage ?? AppImages.dummyUI),
                  height: height,
                ),
      ),
    );
  }
}
