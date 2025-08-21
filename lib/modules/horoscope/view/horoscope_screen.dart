import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/horoscope/controllers/horoscope_screen_controller.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import '../../../utils/customTexts/my_sf_text.dart';

class HoroscopeScreen extends StatelessWidget {
  HoroscopeScreen({super.key});
  final HoroscopeScreenController controller =
      Get.put(HoroscopeScreenController());
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SizedBox(
          width: width * 0.9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MySFText(
                text: 'Horoscope',
                fontWeight: FontWeight.bold,
                fontSize: height * 0.04,
                color: AppColors.white,
              ),
              Expanded(
                child: Obx(() {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        Center(
                          child: Column(
                            children: [
                              CacheImage(
                                image: controller
                                        .horoScopeData.value?.data?.image ??
                                    '',
                                height: height * 0.2,
                                width: height * 0.2,
                              ),
                              SizedBox(height: height * 0.01),
                              MySFText(
                                text: controller
                                        .horoScopeData.value?.data?.name ??
                                    '',
                                fontWeight: FontWeight.w500,
                                fontSize: height * 0.025,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: height * 0.04),

                        /// Horoscope Quote Card
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.05,
                            vertical: height * 0.025,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF231942),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: MySFText(
                            text: controller
                                    .horoScopeData.value?.data?.description ??
                                '',
                            color: Color(0xFFDDDDDD),
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w400,
                            maxLines: 1000,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
