import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_pages.dart';
import '../../../utils/common/custom_elevated_button.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../controller/liked_by_controller.dart';
import '../model/liked_by_model.dart';

class LikeByAccept extends StatelessWidget {
  List<LikedByData> users = [];
  LikeByAccept({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        gridDelegate: gridDelegate,
        itemBuilder: itemBuilders,
        itemCount: users.length);
  }

  SliverGridDelegate gridDelegate =
      const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 0.78,
    mainAxisSpacing: 10,
    crossAxisSpacing: 10,
  );
  Widget itemBuilders(BuildContext context, int index) {
    var width = MediaQuery.sizeOf(context).width;
    var user = users[index];
    return users.isEmpty == true
        ? const Center(child: Text("No data found"))
        : GestureDetector(
            onTap: () {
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
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10)),
                    clipBehavior: Clip.hardEdge,
                    child: Image.network(
                      user.profilePicture ?? '',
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
                      MySFText(text: user.name ?? '', color: Colors.white),
                      MySFText(
                          text: "Age: ${user.age.toString()}",
                          color: Colors.white),
                      CustomElevatedButton(
                          text: "Accept request",
                          buttonHeight: width * 0.008,
                          buttonWidth: width / 2 - 30,
                          buttonColor: AppColors.primary,
                          textColor: AppColors.white,
                          borderRadius: width / 2,
                          borderColor: AppColors.primary,
                          onPressed: () {
                            // homeController.matchEngine.currentItem?.like();
                            // homeController.showHearts();
                          })
                    ],
                  ),
                ],
              ),
            ),
          );
  }
}
