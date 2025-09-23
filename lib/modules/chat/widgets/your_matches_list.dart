import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/chat/controller/chat_controller.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/constants/app_images.dart';

class YourMatchesList extends StatelessWidget {
  final ChatController controller;
  final double height;
  final double width;

  const YourMatchesList({
    super.key,
    required this.controller,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height * 0.12,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: controller.matchedProfiles.value!.matches!.length,
        separatorBuilder: (_, __) => SizedBox(width: width * 0.04),
        itemBuilder: (context, index) {
          final user = controller.matchedProfiles.value!.matches![index];
          return GestureDetector(
            onTap: () {
              var json = user as Object;
              context.push(AppRoutes.CHAT_DETAIL_SCREEN, extra: json);
            },
            child: Column(
              children: [
                CircleAvatar(
                  radius: width * 0.07,
                  backgroundColor: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(1.0),
                    child: CircleAvatar(
                      radius: width * 0.068,
                      backgroundColor: Color(0xFF04B2F8),
                      child: ClipOval(
                        child: CacheImage(
                          image: user.image ?? '',
                          fit: BoxFit.cover,
                          width: width * 0.14,
                          height: height * 0.14,
                          emptyImage: AppImages.dummyProfile,
                          emptyWidget: Image.asset(AppImages.dummyProfile),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.006),
                MySFText(
                  text: user.name?.capitalize ?? '',
                  color: Colors.white,
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
