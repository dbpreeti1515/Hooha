import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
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
                  if (homeController.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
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
                                    context.push(
                                      AppRoutes.USER_DETAIL_SCREEN,
                                      extra: user.id,
                                    );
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
                                    onTap: () {
                                      
                                    },
                                  ),
                                  SizedBox(width: width * 0.065),
                                  MyIconButton(
                                    width: width,
                                    iconImg: AppImages.likeIcon,
                                    onTap: () {

                                    },
                                  ),
                                ],
                              ),
                            ),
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
}
