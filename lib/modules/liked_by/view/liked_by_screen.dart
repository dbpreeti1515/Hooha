import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/home_controller.dart';
import 'package:hooha/modules/liked_by/controller/liked_by_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../utils/constants/app_sizer.dart';
import '../../../utils/customTexts/my_text.dart';
import '../../home/controller/current_user_controller.dart';
import '../../home/widgets/user_card.dart';
import '../widgets/mystery_card.dart';

class LikedByScreen extends StatelessWidget {
  final LikedByController controller = Get.put(LikedByController());

  LikedByScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    final CurrentUserController currentUserController = Get.find();
    var users = controller.likedByUsers.value!.data;
    var planName = currentUserController.userModel.value?.data?.planName ?? '';
    return Scaffold(
      body: Center(
        child: SizedBox(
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

              SizedBox(height: height * 0.02),
              users!.isEmpty
                  ? SizedBox(
                      height: height * 0.6,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: 1),
                              duration: const Duration(seconds: 1),
                              curve: Curves.easeInOut,
                              builder: (context, value, child) {
                                return Opacity(
                                  opacity: value,
                                  child: Transform.translate(
                                    offset: Offset(0, -10 * value),
                                    child: Transform.scale(
                                      scale: 1 + 0.1 * value,
                                      child: Text(
                                        "🕵️‍♂️",
                                        style:
                                            TextStyle(fontSize: width * 0.18),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: height * 0.02),
                            MyHeadingText(
                              text:
                                  'No users found!\nCheck back later for new likes.',
                              color: Colors.white,
                              fontSize: AppSizer.fontSize18,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  : Expanded(
                      child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: width * 0.0018,
                            crossAxisSpacing: width * 0.07,
                            mainAxisSpacing: width * 0.06,
                            crossAxisCount: 2,
                          ),
                          itemCount: () {
                            if (planName == "Basic") {
                              if (users.length <= 3) {
                                return users
                                    .length; // 1 ya 3 tak jitne aaye, utne hi dikhaye
                              } else {
                                return 4; // 3 cards + 1 MysteryCard
                              }
                            } else {
                              return users.length; // Other plans unlimited
                            }
                          }(),
                          itemBuilder: (context, index) {
                            if (planName == "Basic" && users.length > 3) {
                              if (index < 3) {
                                // Show first 3 users only
                                var user = users[index];
                                return GestureDetector(
                                  onTap: () {
                                    context.push(AppRoutes.USER_DETAIL_SCREEN,
                                        extra: {
                                          "userId": user.id,
                                          "origin": "likedBy"
                                        });
                                  },
                                  child: UserCard(
                                    height: height,
                                    width: width,
                                    isLike: true,
                                    name: user.name,
                                    age: user.age,
                                    image: user.profilePicture,
                                  ),
                                );
                              } else {
                                //else if (index == 3) {
                                // 4th card will always be MysteryCard
                                return MysteryCard(
                                    height: height, width: width);
                                //  }
                              }
                            } else {
                              var user = users[index];
                              return GestureDetector(
                                onTap: () {
                                  context.push(AppRoutes.USER_DETAIL_SCREEN,
                                      extra: {
                                        "userId": user.id,
                                        "origin": "likedBy"
                                      });
                                },
                                child: UserCard(
                                  height: height,
                                  width: width,
                                  isLike: true,
                                  name: user.name,
                                  age: user.age,
                                  image: user.profilePicture,
                                ),
                              );
                            }
                          }),
                    ),
              // SizedBox(height: height * 0.05),
            ],
          ),
        ),
      ),
    );
  }
}
