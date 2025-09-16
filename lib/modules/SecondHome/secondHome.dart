import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/widgets/my_icon_button.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../../routes/app_pages.dart';
import '../../utils/constants/app_images.dart';
import '../../utils/customTexts/my_sf_text.dart';
import '../home/controller/home_controller.dart';

class SecondHome extends StatelessWidget {
  final HomeController homeController = Get.find();
  @override
  Widget build(BuildContext context) {
    homeController.fetchMatchedProfiles();
    return Padding(
      padding: const EdgeInsets.only(right: 10, left: 10),
      child: GridView.builder(
        gridDelegate: gridDelegate,
        itemCount: homeController.profileModel.length,
        itemBuilder: itemBuilder,
      ),
    );
  }

  SliverGridDelegate gridDelegate =
      const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 0.78,
    mainAxisSpacing: 10,
    crossAxisSpacing: 10,
  );
  Widget itemBuilder(BuildContext context, int index) {
    var width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: () {
        var user = homeController.profileModel[index];
        context.push(AppRoutes.USER_DETAIL_SCREEN,
            extra: {"userId": user.id, "origin": "home"});
      },
      child: Card(
        color: Colors.black,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.zero,
        child: Column(
          spacing: 2,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10), topRight: Radius.circular(10)),
              clipBehavior: Clip.hardEdge,
              child: Image.network(
                homeController.profileModel[index].profilePicture,
                fit: BoxFit.cover,
                height: width * 0.35,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) => Image.asset(
                    AppImages.appLogo,
                    height: width * 0.35,
                    width: double.infinity),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MySFText(
                    text: homeController.profileModel[index].name,
                    color: Colors.white),
                MySFText(
                    text:
                        "Age: ${homeController.profileModel[index].age.toString()}",
                    color: Colors.white),
                CustomElevatedButton(
                    text: "Send Requrest",
                    buttonHeight: width * 0.008,
                    buttonWidth: width / 2 - 30,
                    buttonColor: AppColors.primary,
                    textColor: AppColors.white,
                    borderRadius: width / 2,
                    borderColor: AppColors.primary,
                    onPressed: () {
                      homeController.matchEngine.currentItem?.like();
                      homeController.showHearts();
                    })
              ],
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     MyIconButton(
            //       width: width,
            //       iconImg: AppImages.dislikeIcon,
            //       onTap: () {
            //         homeController.matchEngine.currentItem?.nope();
            //       },
            //     ),
            //     SizedBox(width: width * 0.065),
            //     MyIconButton(
            //       width: width,
            //       iconImg: AppImages.likeIcon,
            //       onTap: () {
            //         homeController.matchEngine.currentItem?.like();
            //         homeController.showHearts();
            //       },
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
