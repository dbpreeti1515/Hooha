import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../utils/constants/app_sizer.dart';
import '../../../utils/customTexts/my_text.dart';
import '../../home/widgets/user_card.dart';

class LikedByScreen extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());

  LikedByScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Center(
        child: SizedBox(
          // color: Colors.amber,
          width: width * 0.9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MySFText(
                text: 'Likes',
                fontWeight: FontWeight.bold,
                fontSize: height * 0.04,
                color: Colors.white,
              ),
              homeController.users.isEmpty
                  ? SizedBox(
                      height: height * 0.6,
                      child: Center(
                        child: MyHeadingText(
                            text: 'No users found',
                            color: Colors.white,
                            fontSize: AppSizer.fontSize18),
                      ),
                    )
                  : Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: width * 0.0018,
                          crossAxisSpacing: width * 0.03,
                          mainAxisSpacing: width * 0.05,
                          crossAxisCount: 2,
                        ),
                        itemCount: homeController.users.length,
                        itemBuilder: (context, index) {
                          var user = homeController.users[index];
                          return UserCard(
                            height: height,
                            width: width,
                            user: user,
                            isLike: true,
                          );
                        },
                      ),
                    ),
              // SizedBox(height: height * 0.05),
            ],
          ),
        ),
      ),
    );
  }
}
