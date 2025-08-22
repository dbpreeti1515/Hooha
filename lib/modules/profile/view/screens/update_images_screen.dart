import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/controller/update_images_controller.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/customTexts/my_text.dart';

class UpdateImagesScreen extends StatelessWidget {
  UpdateImagesScreen({super.key});

  final UpdateImagesController controller = Get.put(UpdateImagesController());
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Update Media',
        context: context,
        isBackIcon: true,
      ),
      body: Padding(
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
                    text: "Add Up to 9 Photos",
                    fontSize: AppSizer.fontSize13,
                    color: AppColors.white,
                  ),
                ),
              ),

              SizedBox(height: AppSizer.vertical10),

              SizedBox(height: height * 0.01),

              // GridView for images
              Obx(() {
                final apiImages =
                    currentUserController.userModel.value?.data?.images ?? [];

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: width * 0.002,
                    crossAxisSpacing: width * 0.05,
                    mainAxisSpacing: width * 0.05,
                    crossAxisCount: 3,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    // Case 1: API Images
                    if (index < apiImages.length) {
                      String url = apiImages[index];
                      return Stack(
                        children: [
                          customePhotoContainerWithImage(
                            height,
                            width,
                            url,
                            isNetwork: true,
                          ),
                          Positioned(
                            top: 2,
                            right: 1,
                            child: GestureDetector(
                              onTap: () {
                                controller.deleteImage(url);
                              },
                              child: Container(
                                width: width * 0.06,
                                height: width * 0.06,
                                decoration: BoxDecoration(
                                  color: AppColors.primary, // Background color
                                  shape:
                                      BoxShape.circle, // Shape of the container
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: width * 0.045,
                                  ),
                                ),
                              ),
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
                            height,
                            width,
                            file.path,
                            isNetwork: false,
                          ),
                          Positioned(
                            top: 2,
                            right: 1,
                            child: GestureDetector(
                              onTap: () => controller.removeImage(localIndex),
                              child: Container(
                                width: width * 0.06,
                                height: width * 0.06,
                                decoration: BoxDecoration(
                                  color: AppColors.primary, // Background color
                                  shape:
                                      BoxShape.circle, // Shape of the container
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: width * 0.045,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }

                    // Case 3: Add Button
                    else {
                      return GestureDetector(
                        onTap: () {
                          controller.pickImage();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(width * 0.04),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.add,
                              size: width * 0.07,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                      );
                    }
                  },
                );
              }),
            ],
          ),
        ),
      ),
      floatingActionButton: CustomElevatedButton(
          buttonWidth: width * .9,
          text: "Upload Photos",
          onPressed: () {
            // Navigator.pop(context);
            print("************************************${controller.images}");
          }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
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
            ? Image.network(
                imagePath,
                fit: BoxFit.cover,
                height: height * 0.2,
                width: width * 0.3,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.broken_image, size: width * 0.1),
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
}
