// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/common/custom_elevated_button.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/customTexts/my_sf_text.dart';
import '../controller/liked_by_controller.dart';

class LikeByAccept extends StatelessWidget {
  LikeByAccept({
    super.key,
  });

  final LikedByController controller = Get.put(LikedByController());

  @override
  Widget build(BuildContext context) { 
    controller.getLikedByUsers();
    var users = controller.likedByUsers.value?.data ?? [];
    var height = MediaQuery.sizeOf(context).height; 
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Row(
              children: [
                MySFText(
                    text: 'Accepted',
                    fontWeight: FontWeight.bold,
                    fontSize: height * 0.03,
                    color: AppColors.white),
              ],
            ),
            SizedBox(height: height * 0.01),
            users.isEmpty
                ? SizedBox(
                    height: height * 0.6,
                    child: Center(
                      child: MySFText(
                        text: 'No Users Yet!',
                        color: AppColors.white,
                        fontSize: height * 0.026,
                      ),
                    ))
                : Expanded(
                    child: GridView.builder(
                      gridDelegate: gridDelegate,
                      itemBuilder: itemBuilders,
                      itemCount: users.length,
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  SliverGridDelegate gridDelegate =
      const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 0.75,
    mainAxisSpacing: 10,
    crossAxisSpacing: 10,
  );
  Widget itemBuilders(BuildContext context, int index) {
    var width = MediaQuery.sizeOf(context).width;
    var user = controller.likedByUsers.value?.data?[index];
    return GestureDetector(
      onTap: () {
        context.push(AppRoutes.USER_DETAIL_SCREEN,
            extra: {"userId": user?.id, "origin": "likedBy"});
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
                user?.profilePicture ?? AppImages.dummyProfile,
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MySFText(text: user?.name ?? '', color: Colors.white),
                  MySFText(
                      text: "Age: ${user?.age.toString()}", color: Colors.white),
                  CustomElevatedButton(
                      text: "Accepted",
                      buttonHeight: width * 0.008,
                      buttonWidth: width / 2 - 30,
                      buttonColor: AppColors.primary,
                      textColor: AppColors.white,
                      textSize: width * 0.035,
                      borderRadius: width / 2,
                      borderColor: AppColors.primary,
                      onPressed: () {
                        controller.likeUser(context, user?.id ?? '');
                      })
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
