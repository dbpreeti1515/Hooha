import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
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
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([
            controller.getLikedByUsers(),
            currentUserController.getCurrentUser(),
          ]);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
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
                  ],
                ),
              ),
            ),

            // Empty State
            if (users!.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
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
                                  style: TextStyle(fontSize: width * 0.18),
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
            else
              // Grid
              Obx(() {
                var users = controller.likedByUsers.value?.data ?? [];

                if (users.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("🕵️‍♂️",
                              style: TextStyle(fontSize: width * 0.18)),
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
                  );
                }

                return SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: width * 0.0018,
                      crossAxisSpacing: width * 0.07,
                      mainAxisSpacing: width * 0.06,
                      crossAxisCount: 2,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (planName == "Basic" && users.length > 3) {
                          if (index < 3) {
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
                            return MysteryCard(height: height, width: width);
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
                      },
                      childCount: () {
                        if (planName == "Basic") {
                          if (users.length <= 3) {
                            return users.length;
                          } else {
                            return 4; // 3 + 1 mystery
                          }
                        } else {
                          return users.length;
                        }
                      }(),
                    ),
                  ),
                );
              })
          ],
        ),
      ),
    );
  }
}
