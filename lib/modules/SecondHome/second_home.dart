// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';

import '../../routes/app_pages.dart';
import '../../utils/constants/app_images.dart';
import '../../utils/customTexts/my_sf_text.dart';
import '../home/controller/home_controller.dart';

class SecondHome extends StatelessWidget {
  final HomeController homeController = Get.find();
  @override
  Widget build(BuildContext context) { 
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.only(right: 10, left: 10),
        child: homeController.profileModel.isEmpty
            ? const Center(
                child: Text(
                  "No profiles found",
                  style: TextStyle(color: Colors.white),
                ),
              )
            : GridView.builder(
                gridDelegate: gridDelegate,
                itemCount: homeController.profileModel.length,
                itemBuilder: itemBuilder,
              ),
      );
    });
  }

  SliverGridDelegate gridDelegate =
      const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 0.75, // Slightly adjusted for better fit
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  );

  SecondHome({super.key});
  Widget itemBuilder(BuildContext context, int index) {
    var width = MediaQuery.sizeOf(context).width;
    
    // Safety check to prevent index out of bounds
    if (index >= homeController.profileModel.length) {
      return const SizedBox.shrink();
    }
    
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
                    AppImages.dummyProfile, 
                    height: width * 0.35,
                    width: double.infinity),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Name with overflow protection
                    Flexible(
                      child: MySFText(
                        text: homeController.profileModel[index].name,
                        color: Colors.white,
                        fontSize: 14,
                        maxLines: 1,
                      ),
                    ),
                    // Age with overflow protection
                    Flexible(
                      child: MySFText(
                        text: "Age: ${homeController.profileModel[index].age.toString()}",
                        color: Colors.white,
                        fontSize: 12,
                        maxLines: 1,
                      ),
                    ),
                    // Button with proper sizing
                    SizedBox(
                      height: 32,
                      width: double.infinity,
                      child: CustomElevatedButton(
                        text: "Send Request",
                        buttonHeight: 32,
                        buttonWidth: double.infinity,
                        buttonColor: AppColors.primary,
                        textColor: AppColors.white,
                        borderRadius: 16,
                        borderColor: AppColors.primary,
                        // fontSize: 12,
                        onPressed: () {
                          homeController
                              .likeUser(homeController.profileModel[index].id);
                          // homeController.showHearts();
                        }
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
