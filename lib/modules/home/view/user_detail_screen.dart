import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../controller/home_controller.dart';
import '../model/dummy_user.dart';
import '../widgets/my_icon_button.dart';

class UserDetailScreen extends StatelessWidget {
  final MatchedUser user;

  final HomeController controller = Get.put(HomeController());
  UserDetailScreen({super.key,required this.user});

  @override
  Widget build(BuildContext context) {
    // final MatchedUser user = state.extra as MatchedUser;
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          height: height,
          width: width,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              // Image Section
              SizedBox(
                width: width,
                height: height * 0.7,
                child: PageView.builder(
                  controller: controller.imageController,
                  itemCount: user.profilePicture.length,
                  onPageChanged: controller.updatePage,
                  itemBuilder: (_, index) {
                    return Image.network(
                      user.profilePicture,
                      fit: BoxFit.cover,
                      width: width,
                      height: height * 0.7,
                    );
                  },
                ),
              ),

              SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: height * 0.02),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Back button
                          InkWell(
                            onTap: () {
                              context.pop();
                            },
                            child: Icon(Icons.arrow_back_ios_new,
                                color: AppColors.white),
                            // SvgPicture.asset(
                            //   'assets/arrow_back.svg',
                            //   width: width * 0.07,
                            // ),

                          ),
                          SizedBox(width: width * 0.28),
                          Obx(
                            () => Row(
                              children: List.generate(
                                controller.users.length,
                                (index) => AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  height: 6,
                                  width: controller.currentIndex.value == index
                                      ? 40
                                      : 20,
                                  decoration: BoxDecoration(
                                    color:
                                        controller.currentIndex.value == index
                                            ? Colors.white
                                            : Colors.white24,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.28),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              // context.pop();
                              controller.previousPage();
                            },
                            child: Icon(Icons.arrow_back_ios_new,
                                color: AppColors.white),
                            // SvgPicture.asset(
                            //   'assets/arrow_back.svg',
                            // ),
                          ),
                          InkWell(
                            onTap: () {
                              // context.pop();
                              controller.nextPage();
                            },
                            child: Icon(Icons.arrow_forward_ios,
                                color: AppColors.white),
                            // SvgPicture.asset(
                            //   'assets/arrow_forward.svg',
                            // ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.18),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MyIconButton(
                            width: width,
                            iconImg: AppImages.dislikeIcon,
                            onTap: () {
                              // cardController.swipe(CardSwiperDirection.left);
                            },
                          ),
                          SizedBox(width: width * 0.09),
                          MyIconButton(
                            width: width,
                            iconImg: AppImages.likeIcon,
                            onTap: () {
                              // cardController.swipe(CardSwiperDirection.right);
                            },
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: width,
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05, vertical: height * 0.03),
                      decoration: BoxDecoration(
                          color: AppColors.background.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(width * 0.06)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MySFText(
                            text: user.name,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                            fontSize: width * 0.062,
                          ),
                          SizedBox(height: height * 0.01),
                          Wrap(
                            spacing: width * 0.03,
                            runSpacing: height * 0.01,
                            children: [
                              TileWidget(
                                  iconImg: AppImages.signAries, text: user.zodiacSign),
                              TileWidget(
                                  iconImg: AppImages.balloonIcon, text: user.age.toString()),
                              TileWidget(
                                  iconImg: AppImages.femaleIcon,
                                  text: 'Female'),
                              TileWidget(
                                  iconImg: AppImages.zodiacLogo, text: '25%'),
                              TileWidget(
                                  iconImg: AppImages.japanIcon, text: 'JPN'),
                            ],
                          ),
                          SizedBox(height: height * 0.02),
                          MySFText(
                            text: 'Bio',
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                            color: AppColors.pink,
                          ),
                          SizedBox(height: height * 0.01),

                          MySFText(
                            text:
                                'Adventure-seeker, foodie, & gym-goer. Love nature hikes, DIY projects & good conversations. Let’s chat!',
                            color: AppColors.white,
                          ),

                          SizedBox(height: height * 0.01),

                          // Interests
                          MySFText(
                            text: 'Preferences',
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                            color: AppColors.pink,
                          ),
                          SizedBox(height: height * 0.01),
                          MySFText(
                            text: 'Male, 26',
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),

                          SizedBox(height: height * 0.01),

                          MySFText(
                            text: 'Job',
                            color: AppColors.pink,
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.01),

                          MySFText(
                            text:
                                'Marketing Specialist at a tech startup. I work on campaigns and love exploring new strategies to reach people.',
                            color: AppColors.white,
                          ),

                          SizedBox(height: height * 0.01),

                          MySFText(
                            text: 'Common Hobbies',
                            color: AppColors.pink,
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.01),
                          Wrap(
                            spacing: width * 0.025,
                            runSpacing: height * 0.01,
                            children: [
                              CommonSelectWidget(text: "Card Games"),
                              CommonSelectWidget(text: "Drawing"),
                              CommonSelectWidget(text: "Yoga"),
                            ],
                          ),

                          SizedBox(height: height * 0.01),
                          MySFText(
                            text: 'Hobbies',
                            color: AppColors.pink,
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: height * 0.01),
                          CommonSelectWidget(
                            text: "Yoga",
                            isStatic: true,
                          ),

                          SizedBox(
                            height: height * 0.1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class TileWidget extends StatelessWidget {
  final String? iconImg;
  final String? text;

  const TileWidget({
    super.key,
    this.iconImg,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.0045,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconImg ?? '',
            height: width * 0.045,
          ),
          SizedBox(width: width * 0.02),
          MySFText(
            text: text ?? '',
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: width * 0.035,
          ),
        ],
      ),
    );
  }
}

class CommonSelectWidget extends StatelessWidget {
  final String text;
  final bool isStatic;
  final String? iconImg;

  const CommonSelectWidget({
    super.key,
    required this.text,
    this.iconImg,
    this.isStatic = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.035,
        vertical: width * 0.018,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2442),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(AppImages.ic_social_culture,
              height: width * 0.045), // optional per type
          SizedBox(width: width * 0.02),
          MySFText(
            text: text,
            fontSize: width * 0.033,
            fontWeight: FontWeight.w400,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}
