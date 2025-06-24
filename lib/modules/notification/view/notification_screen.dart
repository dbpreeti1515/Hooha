import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            SizedBox(height: height * 0.02),
            NotificationItem(
              heading:
                  'You have got a new match! Check out your latest connection',
              time: '2 mins ago',
            ),
            NotificationItem(
              heading:
                  'Hey there! Your weekly horoscope is now available. Check it out to see what the stars have in store for you!',
              time: '5 mins ago',
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final String heading;
  // final String description;
  final String time;

  const NotificationItem({
    super.key,
    required this.heading,
    // required this.description,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.only(bottom: height * 0.02),
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        // color: theme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(AppImages.notificationIcon),
              SizedBox(width: width * 0.03),
              SizedBox(
                width: width * 0.57,
                child: MySFText(
                  text: heading,
                  fontSize: width * 0.038,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                ),
              ),
              const Spacer(),
              MySFText(
                text: time,
                fontSize: width * 0.030,
                color: Colors.grey.shade600,
              ),
            ],
          ),
          // SizedBox(height: height * 0.01),
          // Padding(
          //   padding: EdgeInsets.only(left: width * 0.11),
          //   child: MySFText(
          //     text: description,
          //     fontSize: width * 0.04,
          //     color: Colors.black87,
          //   ),
          // ),
        ],
      ),
    );
  }
}
