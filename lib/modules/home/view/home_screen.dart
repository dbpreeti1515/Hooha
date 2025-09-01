import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/models/profile_model.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:lottie/lottie.dart';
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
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
                  if (homeController.isOneTimeLoaderShow.value) {
                    if (homeController.isLoading.value) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                  }

                  return homeController.profileModel.isNotEmpty
                      ? Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            SwipeCards(
                              matchEngine: homeController.matchEngine,
                              itemBuilder: (context, index) {
                                final user = homeController.profileModel[index];

                                bool isZodiac = user.specialIcon;

                                return GestureDetector(
                                  onTap: () {
                                    context.push(AppRoutes.USER_DETAIL_SCREEN,
                                        extra: {
                                          "userId": user.id,
                                          "origin": "home"
                                        });
                                  },
                                  child: UserCard(
                                      height: height,
                                      width: width,
                                      name: user.name,
                                      age: user.age.toString(),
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
                                print(
                                    '🌀 Swiped to user: ${user.name} (${user.id})');
                              },
                              upSwipeAllowed: false,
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
                                            homeController
                                                .matchEngine.currentItem
                                                ?.nope();
                                            setState(() {});
                                          },
                                        ),
                                        SizedBox(width: width * 0.065),
                                        MyIconButton(
                                          width: width,
                                          iconImg: AppImages.likeIcon,
                                          onTap: () {
                                            homeController
                                                .matchEngine.currentItem
                                                ?.like();
                                            homeController.showHearts();

                                            setState(() {});
                                          },
                                        ),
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
                            _buildHeartsAnimation(height, width)
                          ],
                        )
                      : const Center(
                          child: Text(
                            'No matched users',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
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
}



 