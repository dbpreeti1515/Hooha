import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/horoscope/controllers/horoscope_screen_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import '../../../utils/customTexts/my_sf_text.dart';

class HoroscopeScreen extends StatelessWidget {
  HoroscopeScreen({super.key});
  final HoroscopeScreenController controller =
      Get.put(HoroscopeScreenController());
  final AppStatusController appStatusController = Get.find();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: appStatusController.appStatus.value?.data?.appStatus == true ? SizedBox.shrink() : Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            shape: CircleBorder(side: BorderSide(width: 0)),
            backgroundColor: AppColors.chatBlueGrey,
            tooltip: 'Ai Bot',
            onPressed: () {
              context.push(AppRoutes.chatBotScreen);
            },
            child: SvgPicture.asset(AppSvg.aiBot),
          ),
          SizedBox(height: width * .015),
          MySFText(
            text: "Hooha Bot",
            color: AppColors.white,
            fontSize: AppSizer.fontSize14,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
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
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius:
                                      BorderRadius.circular(width * 1),
                                  border: Border.all(
                                    color: AppColors.border,
                                    width: width * 0.0005,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.border
                                          .withAlpha((0.5*255).round()), // shadow color
                                      blurRadius: 8, // softness of shadow
                                      spreadRadius: 1, // how far it spreads
                                      offset: const Offset(
                                          0, 0), // 0,0 = shadow on all sides
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(width * 1),
                                  child: CacheImage(
                                    image: controller
                                            .horoScopeData.value?.data?.image ??
                                        '',
                                    height: height * 0.2,
                                    width: height * 0.2,
                                  ),
                                ),
                              ),
                              SizedBox(height: height * 0.01),
                              MySFText(
                                text: controller
                                        .horoScopeData.value?.data?.name ??
                                    '',
                                fontWeight: FontWeight.w500,
                                fontSize: height * 0.025,
                                color: AppColors.white,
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
                          child: Html(data: controller
                                    .horoScopeData.value?.data?.description ?? '' , 
                                    style: {
                                      'body': Style(
                                        color: AppColors.white,
                                        fontSize: FontSize(width * 0.038),
                                        fontWeight: FontWeight.w400,
                                        textAlign: TextAlign.center,
                                        maxLines: 1000
                                      ),
                                    },),
                          // child: MySFText(
                          //   text: controller
                          //           .horoScopeData.value?.data?.description ??
                          //       '',
                          //   color: Color(0xFFDDDDDD),
                          //   fontSize: width * 0.038,
                          //   fontWeight: FontWeight.w400,
                          //   maxLines: 1000,
                          //   textAlign: TextAlign.center,
                          // ),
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
