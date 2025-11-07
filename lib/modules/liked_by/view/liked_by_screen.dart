import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/liked_by/controller/liked_by_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import '../../../forDeployment/app_controller/app_status_controller.dart';
import '../../../utils/constants/app_sizer.dart';
import '../../../utils/customTexts/my_text.dart';
import '../../home/controller/current_user_controller.dart';
import '../../home/widgets/user_card.dart';
import '../widgets/mystery_card.dart';
import 'like_by_accept.dart';

class LikedByScreen extends StatelessWidget {
  final LikedByController controller = Get.put(LikedByController());
  final AppStatusController appStatusController = Get.find();

  LikedByScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    final CurrentUserController currentUserController = Get.find();
    // var users = controller.likedByUsers.value!.data;
    // var friends = controller.friendFinder.value!.data;
    var planName = currentUserController.userModel.value?.data?.planName ?? '';
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;

    return Scaffold(
      body: appStatus == true
          ? LikeByAccept()
          : RefreshIndicator(
              onRefresh: () async {
                await Future.wait([
                  controller.getLikedByUsers(),
                  // controller.getFindsFriends(),
                  currentUserController.getCurrentUser(),
                ]);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MySFText(
                          text: 'Likes',
                          fontWeight: FontWeight.bold,
                          fontSize: height * 0.04,
                          color: AppColors.white,
                        ),
                        SizedBox(height: height * 0.01),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Obx(() {
                      var users = controller.likedByUsers.value?.data ?? [];
                      if (controller.isLoading.value) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 20,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.75,
                            ),
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              return shimmerCard(
                                cardWidth: width * 0.42,
                                imageHeight: height * 0.28,
                                borderRadius:
                                    BorderRadius.circular(width * 0.05),
                              );
                            },
                          ),
                        );
                      }

                      if (users.isEmpty) {
                        return SingleChildScrollView(
                          physics: AlwaysScrollableScrollPhysics(),
                          child: SizedBox(
                            height: height * .65,
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Lottie.asset(
                                      'assets/lottie/no_user_found.json',
                                      height: height * 0.3),
                                  MyHeadingText(
                                    text:
                                        "No users found! \nCheck back later for new likes.",
                                    color: Colors.white,
                                    fontSize: AppSizer.fontSize18,
                                    textAlign: TextAlign.center,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                      return GridView.builder(
                        padding:
                            EdgeInsets.symmetric(horizontal: width * 0.025),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: width * 0.001623,
                          crossAxisSpacing: width * 0.07,
                          mainAxisSpacing: width * 0.06,
                          crossAxisCount: 2,
                        ),
                        itemCount: () {
                          if (planName == "Basic" && users.length > 3) {
                            return 4;
                          } else if (planName == "Plus" && users.length > 5) {
                            return 4;
                          } else if (planName == "Gold" && users.length > 10) {
                            return 4;
                          } else {
                            return users.length;
                          }
                        }(),
                        itemBuilder: (context, index) {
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
                              return Align(
                                alignment: Alignment.topRight,
                                child: SizedBox(
                                  height: height * .275,
                                  child:
                                      MysteryCard(height: height, width: width),
                                ),
                              );
                            }
                          } else if (planName == "Plus" && users.length > 5) {
                            if (index < 5) {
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
                              return Align(
                                alignment: Alignment.topRight,
                                child: SizedBox(
                                  height: height * .275,
                                  child:
                                      MysteryCard(height: height, width: width),
                                ),
                              );
                            }
                          } else if (planName == "Gold" && users.length > 10) {
                            if (index < 10) {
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
                              return Align(
                                alignment: Alignment.topRight,
                                child: SizedBox(
                                  height: height * .275,
                                  child:
                                      MysteryCard(height: height, width: width),
                                ),
                              );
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
                      );
                    }),
                  ),

                  // Expanded(
                  //   child: Padding(
                  //     padding: EdgeInsets.symmetric(horizontal: width * .02),
                  //     child: CustomTabBar(
                  //       isLikedBy: true,
                  //       borderRadius: BorderRadius.circular(width * .013),
                  //       tabHeight: width * .1,
                  //       spacing: 0,
                  //       tabs: controller.tabs,
                  //       tabViews: [
                  //         // if (users!.isEmpty)
                  //         //   SingleChildScrollView(
                  //         //     physics: const AlwaysScrollableScrollPhysics(),
                  //         //     child: SizedBox(
                  //         //       height: height * .5,
                  //         //       child: Center(
                  //         //         child: Column(
                  //         //           mainAxisAlignment: MainAxisAlignment.center,
                  //         //           children: [
                  //         //             TweenAnimationBuilder<double>(
                  //         //               tween: Tween(begin: 0, end: 1),
                  //         //               duration: const Duration(seconds: 1),
                  //         //               curve: Curves.easeInOut,
                  //         //               builder: (context, value, child) {
                  //         //                 return Opacity(
                  //         //                   opacity: value,
                  //         //                   child: Transform.translate(
                  //         //                     offset: Offset(0, -10 * value),
                  //         //                     child: Transform.scale(
                  //         //                       scale: 1 + 0.1 * value,
                  //         //                       child: Text(
                  //         //                         "🕵️‍♂️",
                  //         //                         style: TextStyle(
                  //         //                             fontSize: width * 0.18),
                  //         //                       ),
                  //         //                     ),
                  //         //                   ),
                  //         //                 );
                  //         //               },
                  //         //             ),
                  //         //             SizedBox(height: height * 0.02),
                  //         //             MyHeadingText(
                  //         //               text:
                  //         //                   'No users found!\nCheck back later for new likes.',
                  //         //               color: Colors.white,
                  //         //               fontSize: AppSizer.fontSize18,
                  //         //               textAlign: TextAlign.center,
                  //         //             ),
                  //         //           ],
                  //         //         ),
                  //         //       ),
                  //         //     ),
                  //         //   )
                  //         // else
                  //           // Grid for Users (use GridView instead of SliverGrid)
                  //           Obx(() {
                  //             var users =
                  //                 controller.likedByUsers.value?.data ?? [];
                  //             if (users.isEmpty) {
                  //               return SingleChildScrollView(
                  //                 physics: AlwaysScrollableScrollPhysics(),
                  //                 child: SizedBox(
                  //                   height: height * .5,
                  //                   child: Center(
                  //                     child: Column(
                  //                       mainAxisAlignment:
                  //                           MainAxisAlignment.center,
                  //                       children: [
                  //                         Text("🕵️‍♂️",
                  //                             style: TextStyle(
                  //                                 fontSize: width * 0.18)),
                  //                         SizedBox(height: height * 0.02),
                  //                         MyHeadingText(
                  //                           text:
                  //                               'Check back later for new likes.',
                  //                           color: Colors.white,
                  //                           fontSize: AppSizer.fontSize18,
                  //                           textAlign: TextAlign.center,
                  //                         ),
                  //                       ],
                  //                     ),
                  //                   ),
                  //                 ),
                  //               );
                  //             }
                  //             return GridView.builder(
                  //               padding: EdgeInsets.symmetric(
                  //                   horizontal: width * 0.025),
                  //               gridDelegate:
                  //                   SliverGridDelegateWithFixedCrossAxisCount(
                  //                 childAspectRatio: width * 0.001623,
                  //                 crossAxisSpacing: width * 0.07,
                  //                 mainAxisSpacing: width * 0.06,
                  //                 crossAxisCount: 2,
                  //               ),
                  //               itemCount: () {
                  //                 if (planName == "Basic" && users.length > 3) {
                  //                   return 4;
                  //                 } else {
                  //                   return users.length;
                  //                 }
                  //               }(),
                  //               itemBuilder: (context, index) {
                  //                 if (planName == "Basic" && users.length > 3) {
                  //                   if (index < 3) {
                  //                     var user = users[index];
                  //                     return GestureDetector(
                  //                       onTap: () {
                  //                         context.push(
                  //                             AppRoutes.USER_DETAIL_SCREEN,
                  //                             extra: {
                  //                               "userId": user.id,
                  //                               "origin": "likedBy"
                  //                             });
                  //                       },
                  //                       child: UserCard(
                  //                         height: height,
                  //                         width: width,
                  //                         isLike: true,
                  //                         name: user.name,
                  //                         age: user.age,
                  //                         image: user.profilePicture,
                  //                       ),
                  //                     );
                  //                   } else {
                  //                     return Align(
                  //                       alignment: Alignment.topRight,
                  //                       child: SizedBox(
                  //                         height: height * .275,
                  //                         child: MysteryCard(
                  //                             height: height, width: width),
                  //                       ),
                  //                     );
                  //                   }
                  //                 } else {
                  //                   var user = users[index];
                  //                   return GestureDetector(
                  //                     onTap: () {
                  //                       context.push(
                  //                           AppRoutes.USER_DETAIL_SCREEN,
                  //                           extra: {
                  //                             "userId": user.id,
                  //                             "origin": "likedBy"
                  //                           });
                  //                     },
                  //                     child: UserCard(
                  //                       height: height,
                  //                       width: width,
                  //                       isLike: true,
                  //                       name: user.name,
                  //                       age: user.age,
                  //                       image: user.profilePicture,
                  //                     ),
                  //                   );
                  //                 }
                  //               },
                  //             );
                  //           }),

                  //         // Second index of Tab Index
                  //         // if (friends!.isEmpty)
                  //         //   SingleChildScrollView(
                  //         //     physics: AlwaysScrollableScrollPhysics(),
                  //         //     child: SizedBox(
                  //         //       height: height * .5,
                  //         //       child: Center(
                  //         //         child: Column(
                  //         //           mainAxisAlignment: MainAxisAlignment.center,
                  //         //           children: [
                  //         //             TweenAnimationBuilder<double>(
                  //         //               tween: Tween(begin: 0, end: 1),
                  //         //               duration: const Duration(seconds: 1),
                  //         //               curve: Curves.easeInOut,
                  //         //               builder: (context, value, child) {
                  //         //                 return Opacity(
                  //         //                   opacity: value,
                  //         //                   child: Transform.translate(
                  //         //                     offset: Offset(0, -10 * value),
                  //         //                     child: Transform.scale(
                  //         //                       scale: 1 + 0.1 * value,
                  //         //                       child: Text(
                  //         //                         "🕵️‍♂️",
                  //         //                         style: TextStyle(
                  //         //                             fontSize: width * 0.18),
                  //         //                       ),
                  //         //                     ),
                  //         //                   ),
                  //         //                 );
                  //         //               },
                  //         //             ),
                  //         //             SizedBox(height: height * 0.02),
                  //         //             MyHeadingText(
                  //         //               text: 'No friends found.',
                  //         //               color: Colors.white,
                  //         //               fontSize: AppSizer.fontSize18,
                  //         //               textAlign: TextAlign.center,
                  //         //             ),
                  //         //           ],
                  //         //         ),
                  //         //       ),
                  //         //     ),
                  //         //   )
                  //         // else
                  //           Obx(() {
                  //             var friends =
                  //                 controller.friendFinder.value?.data ?? [];
                  //             if (friends.isEmpty) {
                  //               return SingleChildScrollView(
                  //                 physics: AlwaysScrollableScrollPhysics(),
                  //                 child: SizedBox(
                  //                   height: height * .5,
                  //                   child: Center(
                  //                     child: Column(
                  //                       mainAxisAlignment:
                  //                           MainAxisAlignment.center,
                  //                       children: [
                  //                         Text("🕵️‍♂️",
                  //                             style: TextStyle(
                  //                                 fontSize: width * 0.18)),
                  //                         SizedBox(height: height * 0.02),
                  //                         MyHeadingText(
                  //                           text: 'No friends found!.',
                  //                           color: AppColors.white,
                  //                           fontSize: AppSizer.fontSize18,
                  //                           textAlign: TextAlign.center,
                  //                         ),
                  //                       ],
                  //                     ),
                  //                   ),
                  //                 ),
                  //               );
                  //             }
                  //             return GridView.builder(
                  //               padding: EdgeInsets.symmetric(
                  //                   horizontal: width * 0.025),
                  //               gridDelegate:
                  //                   SliverGridDelegateWithFixedCrossAxisCount(
                  //                 childAspectRatio: width * 0.001623,
                  //                 crossAxisSpacing: width * 0.06,
                  //                 mainAxisSpacing: width * 0.005,
                  //                 crossAxisCount: 2,
                  //               ),
                  //               itemCount: () {
                  //                 if (planName == "Basic" &&
                  //                     friends.length > 3) {
                  //                   return 4;
                  //                 } else {
                  //                   return friends.length;
                  //                 }
                  //               }(),
                  //               itemBuilder: (context, index) {
                  //                 if (planName == "Basic" &&
                  //                     friends.length > 3) {
                  //                   if (index < 3) {
                  //                     var friend = friends[index];
                  //                     return GestureDetector(
                  //                       onTap: () {
                  //                         context.push(
                  //                             AppRoutes.USER_DETAIL_SCREEN,
                  //                             extra: {
                  //                               "userId": friend.id,
                  //                               "origin": "likedBy"
                  //                             });
                  //                       },
                  //                       child: UserCard(
                  //                         height: height,
                  //                         width: width,
                  //                         isLike: true,
                  //                         name: friend.name,
                  //                         age: friend.age,
                  //                         image: friend.profilePicture,
                  //                       ),
                  //                     );
                  //                   } else {
                  //                     return Align(
                  //                       alignment: Alignment.topRight,
                  //                       child: SizedBox(
                  //                         height: height * .275,
                  //                         child: MysteryCard(
                  //                             height: height, width: width),
                  //                       ),
                  //                     );
                  //                   }
                  //                 } else {
                  //                   var friend = friends[index];
                  //                   return GestureDetector(
                  //                     onTap: () {
                  //                       context.push(
                  //                           AppRoutes.USER_DETAIL_SCREEN,
                  //                           extra: {
                  //                             "userId": friend.id,
                  //                             "origin": "likedBy"
                  //                           });
                  //                     },
                  //                     child: UserCard(
                  //                       height: height,
                  //                       width: width,
                  //                       isLike: true,
                  //                       name: friend.name,
                  //                       age: friend.age,
                  //                       image: friend.profilePicture,
                  //                     ),
                  //                   );
                  //                 }
                  //               },
                  //             );
                  //           }),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
    );
  }

  Widget shimmerCard(
      {required double cardWidth,
      required double imageHeight,
      required BorderRadius borderRadius}) {
    return Shimmer.fromColors(
      baseColor: AppColors.chatBlueGrey,
      highlightColor: AppColors.chatBlueGrey.withAlpha((.6 * 255).round()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: imageHeight,
            width: cardWidth,
            decoration: BoxDecoration(
              color: AppColors.chatBlueGrey.withAlpha((.9 * 255).round()),
              borderRadius: borderRadius,
            ),
          ),
        ],
      ),
    );
  }
}
