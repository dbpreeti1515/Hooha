import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/controller/update_images_controller.dart';
import 'package:hooha/modules/registrations/view/widget/max_photo_bottom_sheet.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/components/images/cache_image.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/constants/app_urls.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/customTexts/my_text.dart';
import 'package:hooha/utils/subscription_manage_utils.dart';

class UpdateImagesScreen extends StatelessWidget {
  UpdateImagesScreen({super.key});

  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    final UpdateImagesController controller = Get.put(UpdateImagesController());

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Get.delete<UpdateImagesController>();
        }
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Update Media',
          context: context,
          isBackIcon: true,
          onBackPress: () {
            Get.delete<UpdateImagesController>();
            context.pop();
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.015,
              vertical: height * 0.01,
            ),
            child: Container(
              margin: EdgeInsets.only(bottom: height * 0.02),
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.03,
                vertical: height * 0.02,
              ),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 1,
                    spreadRadius: 1,
                    color: AppColors.black.withAlpha((0.1 * 255).round()),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row
          
                  MyMarkoOneText(
                    text: "Media",
                    fontSize: AppSizer.fontSize22,
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: height * 0.021),
                  Container(
                    height: height * 0.035,
                    width: width * 0.35,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * 0.1),
                        color: AppColors.primary),
                    child: Center(
                      child: MySFText(
                        text: "Add Up to 10 Photos",
                        fontSize: AppSizer.fontSize13,
                        color: AppColors.white,
                      ),
                    ),
                  ),
          
                  SizedBox(height: AppSizer.vertical10 + height * 0.01),
          
                  // GridView for images
                  GetBuilder<UpdateImagesController>(
                    builder: (controller) {
                      final apiImages =
                          currentUserController.userModel.value?.data?.images ??
                              [];
          
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: width * 0.002,
                          crossAxisSpacing: width * 0.05,
                          mainAxisSpacing: width * 0.05,
                          crossAxisCount: 3,
                        ),
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          // Case 1: API Images
                          if (index < apiImages.length) {
                            String url = apiImages[index];
                            final image = url
                                .replaceAll(
                                    "${AppUrls.baseUrl}/",
                                    '')
                                .trim();
                            return Stack(
                              children: [
                                customePhotoContainerWithImage(height, width, url,
                                    isNetwork: true),
                                Positioned(
                                  top: 2,
                                  right: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      // Ensure user cannot delete last remaining image
                                      final apiImagesCount = apiImages.length;
                                      final localImagesCount = controller.images.length;
                                      final totalImages = apiImagesCount + localImagesCount;
                                      if (totalImages <= 1) {
                                        Fluttertoast.showToast(msg: "At least one photo is required.");
                                        return;
                                      }
                                      controller.deleteUserImages(context, image);
                                    },
                                    child: closeBtn(width),
                                  ),
                                ),
                              ],
                            );
                          }
                      
                          // Case 2: Local Images
                          else if (index <
                              apiImages.length + controller.images.length) {
                            int localIndex = index - apiImages.length;
                            File file = controller.images[localIndex];
                            return Stack(
                              children: [
                                customePhotoContainerWithImage(
                                    height, width, file.path,
                                    isNetwork: false),
                                Positioned(
                                  top: 2,
                                  right: 1,
                                  child: GestureDetector(
                                    onTap: () =>
                                        controller.removeLocalImage(localIndex),
                                    child: closeBtn(width),
                                  ),
                                ),
                              ],
                            );
                          }
                      
                          // Case 3: Add Button
                          else {
                            return GestureDetector(
                              onTap: () => controller.pickMultipleImage(
                                  overrideApiCount: apiImages.length),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius:
                                      BorderRadius.circular(width * 0.04),
                                ),
                                child: Center(
                                  child: Icon(Icons.add,
                                      size: width * 0.07,
                                      color: Colors.grey.shade700),
                                ),
                              ),
                            );
                          }
                        },
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: SafeArea(
          child: CustomElevatedButton(
              buttonWidth: width * .9,
              text: "Upload Photos",
              onPressed: () {
                final totalSelectedImages = controller.images.length +
                    currentUserController.userModel.value!.data!.images!.length;
                final planName =
                    currentUserController.userModel.value?.data?.planName;
                final maxAllowed =
                    SubscriptionManageUtils.getMaxImages(planName);

                if (totalSelectedImages > maxAllowed) {
                  maxPhotoBottomSheet(context,
                      type: 'pics',
                      count: maxAllowed,
                      selectedCount: totalSelectedImages.toString(), onTap: () {
                    context.pop();
                    context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
                      "origin": "update_images",
                    });
                  }, gotItOnTap: () {
                    context.pop();
                    context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
                      "origin": "update_images",
                    });
                  });
                } else if (totalSelectedImages > 0) {
                  controller.updateUserImages(context);
                } else {
                  Fluttertoast.showToast(msg: "Please select at least 1 image");
                }
              }),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }

  /// Common widget for API & Local images
  Widget customePhotoContainerWithImage(
    double height,
    double width,
    String imagePath, {
    bool isNetwork = false,
  }) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(width * 0.04),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(width * 0.04),
        child: isNetwork
            ? CacheImage(
                image: imagePath,
                fit: BoxFit.cover,
                height: height * 0.2,
                width: width * 0.3,
                  errorWidget: Icon(Icons.broken_image, size: width * 0.1),
              )
            : Image.file(
                File(imagePath),
                fit: BoxFit.cover,
                height: height * 0.2,
                width: width * 0.3,
              ),
      ),
    );
  }

  Widget closeBtn(double width) {
    return Container(
      width: width * 0.06,
      height: width * 0.06,
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.close, color: Colors.white, size: width * 0.045),
    );
  }
}
