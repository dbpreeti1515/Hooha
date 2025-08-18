import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../utils/constants/app_images.dart';
import '../controller/current_user_controller.dart';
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
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    var user = currentUserController.userModel.value;

    return Scaffold(
      body: Obx(() {

        // if (homeController.isLoading.value) {
        //   // Show loader while data is loading
        //   return Center(
        //     child: CircularProgressIndicator(),
        //   );
        // }

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: height * 0.02),
              SizedBox(
                height: height * 0.7,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    SwipeCards(
                      matchEngine: homeController.matchEngine,
                      itemBuilder: (context, index) {
                        final user = homeController.matchedUsers[index];
                        return GestureDetector(
                          onTap: () {
                            context.push(
                              AppRoutes.USER_DETAIL_SCREEN,
                              extra: user.toJson(),
                            );
                          },
                          child: UserCard(
                            height: height,
                            width: width,
                            user: user,
                          ),
                        );
                      },
                      onStackFinished: () {
                        print('End of deck');
                      },
                      itemChanged: (SwipeItem item, int index) {
                        print("Card changed $index");
                      },
                      upSwipeAllowed: false,
                      fillSpace: false,
                    ),
                    Positioned(
                      top: height * 0.58,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MyIconButton(
                            width: width,
                            iconImg: AppImages.dislikeIcon,
                            onTap: () {},
                          ),
                          SizedBox(width: width * 0.065),
                          MyIconButton(
                            width: width,
                            iconImg: AppImages.likeIcon,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}


