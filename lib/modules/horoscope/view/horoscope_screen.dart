import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/horoscope/controllers/horoscope_screen_controller.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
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
                              Image.network(
                                controller.horoScopeData.value?.data?.image ??
                                    '',
                              ),
                              SizedBox(height: height * 0.01),
                              MySFText(
                                text: 'Gemini',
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
                            text:
                                "Curiosity drives you to explore new ideas and opportunities. This week, your communication skills will open doors, especially in work or social settings. Be mindful of overcommitting; balance your time to avoid burnout. Take a moment to reflect and organize your priorities for better clarity.Curiosity drives you to explore new ideas and opportunities. This week, your communication skills will open doors, especially in work or social settings. Be mindful of overcommitting; balance your time to avoid burnout. Take a moment to reflect and organize your priorities for better clarity. Curiosity drives you to explore new ideas and opportunities. ",
                            color: Color(0xFFDDDDDD),
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w400,
                            maxLines: 1000,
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
