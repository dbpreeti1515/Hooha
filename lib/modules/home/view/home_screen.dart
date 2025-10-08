import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/models/profile_model.dart';
import 'package:hooha/modules/SecondHome/second_home.dart';
import 'package:hooha/modules/registrations/controller/subscription_screen_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_svg.dart';
import 'package:hooha/utils/customTexts/my_text.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../utils/constants/app_images.dart';
import '../controller/home_controller.dart';
import '../widgets/my_icon_button.dart';
import '../widgets/user_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController homeController = Get.put(HomeController());
  final AppStatusController appStatusController = Get.find();
  final SubscriptionScreenController subscriptionScreenController =
      Get.put(SubscriptionScreenController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;
    homeController.fetchMatchedProfiles();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            //SizedBox(height: height * 0.00),
            SizedBox(
              height: height * 0.7,
              child: Obx(
                () {
                  // final hasSuperLikePlan = subscriptionScreenController
                  //         .subscriptionplan.value?.data
                  //         ?.any((plan) =>
                  //             plan.isActive == true &&
                  //             plan.superLike == true) ??
                      false;
                  if (homeController.isLoading.value) {
                    return appStatus == true
                        ? Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: GridView.builder(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
                                  borderRadius: BorderRadius.circular(width * 0.05),
                                );
                              },
                            ),
                          )
                        : Center(
                            child: shimmerCard(
                                cardWidth: width * 0.82,
                                imageHeight: height * 0.62,
                                borderRadius:
                                    BorderRadius.circular(width * 0.05)),
                          );
                  }

                  return homeController.profileModel.isNotEmpty
                      ? appStatus == true
                          ? SecondHome() 
                          : Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                SwipeCards(
                                  matchEngine: homeController.matchEngine,
                                  itemBuilder: (context, index) {
                                    final user =
                                        homeController.profileModel[index];

                                    bool isZodiac = user.specialIcon;

                                    return GestureDetector(
                                      onTap: () {
                                        context.push(
                                            AppRoutes.USER_DETAIL_SCREEN,
                                            extra: {
                                              "userId": user.id,
                                              "origin": "home"
                                            });
                                      },
                                      child: UserCard(
                                          height: height,
                                          width: width,
                                          name: user.name,
                                          age: "${user.age.toString()} Years",
                                          image: user.profilePicture,
                                          zodiacImage: user.zodiacImage,
                                          zodiacSign: user.zodiacSign,
                                          isZodiac: isZodiac),
                                    );
                                  },
                                  onStackFinished: () {
                                    homeController.isStackFinished.value = true;
                                  },
                                  itemChanged: (SwipeItem item, int index) {
                                    homeController.currentIndex.value = index;

                                    final user = item.content as ProfileModel;
                                    print('🌀 Swiped to user: ${user.name} (${user.id})');
                                  },
                                  upSwipeAllowed:
                                      true, // Enable up swipe for super like
                                  fillSpace: false,
                                ),
                                homeController.matchEngine.currentItem != null
                                    ? Positioned(
                                        top: height * 0.58,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            MyIconButton(
                                              width: width,
                                              iconImg: AppImages.dislikeIcon,
                                              onTap: () {
                                                final currentUser =
                                                    homeController
                                                            .matchEngine
                                                            .currentItem
                                                            ?.content
                                                        as ProfileModel?;
                                                if (currentUser != null) {
                                                  homeController
                                                      .handleManualSwipe(
                                                          currentUser.id,
                                                          false,
                                                          context: context);
                                                }
                                                setState(() {});
                                              },
                                            ),
                                            SizedBox(width: width * 0.065),
                                            MyIconButton(
                                              width: width,
                                              iconImg: AppImages.likeIcon,
                                              onTap: () {
                                                final currentUser =
                                                    homeController
                                                            .matchEngine
                                                            .currentItem
                                                            ?.content
                                                        as ProfileModel?;
                                                if (currentUser != null) {
                                                  homeController
                                                      .handleManualSwipe(
                                                          currentUser.id, true,
                                                          context: context);
                                                }
                                                setState(() {});
                                              },
                                            ),
                                            SizedBox(width: width * 0.065),
                                            // hasSuperLikePlan
                                            //     ? 
                                                MyIconButton(
                                                    width: width,
                                                    iconImg: AppSvg.icSuperLike,
                                                    onTap: () {
                                                      final currentUser =
                                                          homeController
                                                                  .matchEngine
                                                                  .currentItem
                                                                  ?.content
                                                              as ProfileModel?;
                                                      if (currentUser != null) {
                                                        homeController
                                                            .isSuperLike
                                                            .value = true;

                                                        homeController
                                                            .handleManualSwipe(
                                                                currentUser.id,
                                                                true,
                                                                context: context);
                                                      }
                                                      setState(() {});
                                                    },
                                                  )
                                                // : SizedBox.shrink()
                                          ],
                                        ),
                                      )
                                    : Center(
                                        child: Text(
                                          'No matched users',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                _buildHeartsAnimation(height, width),
                                // Super like swipe indicator
                                // _buildSuperLikeIndicator(height, width, hasSuperLikePlan)
                              ],
                            )
                      : appStatus == true ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [ 
                              MyHeadingText(
                                text: 'No profiles found',
                                color: Colors.white,
                                fontSize: AppSizer.fontSize18,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ) : Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("🕵️‍♂️",
                                  style: TextStyle(fontSize: width * 0.18)),
                              SizedBox(height: height * 0.02),
                              MyHeadingText(
                                text: 'No matches found',
                                color: Colors.white,
                                fontSize: AppSizer.fontSize18,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeartsAnimation(double height, double width) {
    return Obx(
      () => homeController.showingHearts.value
          ? Align(
              alignment: Alignment.bottomCenter,
              child: Lottie.asset(
                'assets/lottie/heart_animation.json',
                width: width * 0.9,
                height: height * 0.9,
              ))
          : const SizedBox(),
    );
  }

  Widget shimmerCard(
      {required double cardWidth,
      required double imageHeight,
      required BorderRadius borderRadius}) {
    var mq = MediaQuery.of(context).size;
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
       appStatusController.appStatus.value?.data?.appStatus == true ? SizedBox.shrink() : SizedBox(height: mq.width * .01),
       appStatusController.appStatus.value?.data?.appStatus == true ? SizedBox.shrink() :   Container(
            height: mq.width * 0.014,
            width: cardWidth * 0.5,
            decoration: BoxDecoration(
              color: AppColors.chatBlueGrey.withAlpha((.9 * 255).round()),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
