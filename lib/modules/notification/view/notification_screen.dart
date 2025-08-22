import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/notification/controller/notification_controller.dart';
import 'package:hooha/utils/formatter/formatter.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});
  final NotificationController controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF0B022C),
        leading: Padding(
          padding: EdgeInsets.only(left: width * 0.02),
          child: InkWell(
              onTap: () {
                context.pop();
              },
              child: Icon(
                Icons.arrow_back_ios,
                color: AppColors.white,
              )),
        ),
        leadingWidth: width * 0.06,
        title: MySFText(
          text: 'Notifications',
          fontSize: width * 0.025,
          color: AppColors.white,
          fontWeight: FontWeight.w500,
        ),
        centerTitle: true,
        toolbarHeight: height * 0.1,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Obx(() {
          final list = controller.notificationList;

          if (list.isEmpty) {
            return Center(child: MySFText(text: "No notifications available."));
          }
          return ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = list[index];
              return NotificationItem(
                title: item.title ?? 'No Title',
                message: item.message ?? 'No Message',
                time: item.createdAt ?? '',
              );
            },
          );
        }),
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final String title;
  final String message;
  final String time;

  const NotificationItem({
    super.key,
    required this.title,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: width * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: height * 0.06,
                width: height * 0.06,
                padding: EdgeInsets.all(width * 0.02),
                decoration: BoxDecoration(
                  // color: AppColors.white,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: SvgPicture.asset(
                  AppImages.notificationIcon,
                  height: height * 0.05,
                  width: height * 0.05,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(width: width * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MySFText(
                      text: title,
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                    SizedBox(height: height * 0.005),
                    MySFText(
                      text: message,
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
          MySFText(
            text: TFormatter.getFormattedTime(time),
            fontSize: width * 0.030,
            color: Colors.grey.shade600,
          ),
        ],
      ),
    );
  }
}
