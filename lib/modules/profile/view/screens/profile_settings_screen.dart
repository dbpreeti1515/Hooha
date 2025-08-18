import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';

import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../../registrations/controller/upload_photos_controller.dart';
import '../widgets/text_field_naviation.dart';

class ProfileDetailsScreen extends StatelessWidget {
  // const UploadPhotos({super.key});

  final UploadPhotosController controller = Get.put(UploadPhotosController());

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
          title: "Profile Setting", isBackIcon: true, context: context),
      body: Center(
        child: SizedBox(
          width: width * 0.95,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Obx(() {
                    controller.imageList[0].value;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: height * 0.021),
                        // Title and Icon
                        MySFText(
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
                        Container(
                          height: height * 0.65,
                          padding: EdgeInsets.all(width * 0.02),
                          // width: double.infinity,
                          child: GridView.builder(
                            padding: EdgeInsets.zero,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 9,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: width * 0.0017,
                              crossAxisSpacing: width * 0.05,
                              mainAxisSpacing: width * 0.05,
                              crossAxisCount: 3,
                            ),
                            itemBuilder: (context, index) {
                              return InkWell(
                                  onTap: () {
                                    controller.pickMultipleImages();
                                  },
                                  child: Obx(
                                    () => controller.imageList[index].value !=
                                            null
                                        ? CustomePhotoContainerWithImage(
                                            height, width, index)
                                        : CustomePhotoContainer(height, width),
                                  )
                                  // CustomePhotoContainer(height, width)
                                  );
                            },
                          ),
                        ),
                        SizedBox(height: height * 0.04),
                        customTextFieldWithNavigation(
                          title: "Personal Details",
                          subtitle: "Jason Carter",
                          context: context,
                          navigateToScreen: AppRoutes.PERSONAL_DETAIL_SCREEN,
                          onTap: () =>
                              context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        ),

                        customTextFieldWithNavigation(
                            title: "Bio",
                            subtitle:
                                "Adventure-Seeker, Foodie, & Gym-Goer. Love...",
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_BIO_SCREEN,
                            onTap: () => () {
                                  context.push(AppRoutes.UPDATE_BIO_SCREEN);
                                }),

                        customTextFieldWithNavigation(
                          title: "Job",
                          subtitle:
                              "Marketing Specialist at a tech startup. I wor...",
                          context: context,
                          navigateToScreen: AppRoutes.UPDATE_JOB_SCREEN,
                          onTap: () =>
                              context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        ),

                        customTextFieldWithNavigation(
                          title: "Hobbies",
                          subtitle: "Card Games, Drawing, Yoga",
                          context: context,
                          navigateToScreen: AppRoutes.UPDATE_HOBBIES_SCREEN,
                          onTap: () =>
                              context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        ),

                        customTextFieldWithNavigation(
                          title: "Gender",
                          subtitle: "Male",
                          context: context,
                          navigateToScreen: AppRoutes.UPDATE__GENDER_SCREEN,
                          onTap: () =>
                              context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        ),

                        customTextFieldWithNavigation(
                          title: "Education Level",
                          subtitle: "College/university",
                          context: context,
                          navigateToScreen: AppRoutes.UPDATE_EDUCATION_SCREEN,
                          onTap: () =>
                              context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        ),

                        customTextFieldWithNavigation(
                          title: "Date of Birth",
                          subtitle: "06/02/1990",
                          context: context,
                          navigateToScreen: AppRoutes.UPDATE_DOB_SCREEN,
                          onTap: () =>
                              context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        ),

                        SizedBox(height: height * 0.01),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget CustomePhotoContainer(double height, double width) {
    return Container(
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
    );
  }

  Widget CustomePhotoContainerWithImage(
      double height, double width, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(width * 0.04),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.04),
            child: Image.file(
              File(controller.imageList[index].value!.path),
              fit: BoxFit.fill,
              height: height * 0.2,
              width: width * 0.3,
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: InkWell(
              onTap: () {
                controller.removeImage(index);
              },
              child: Container(
                width: width * 0.06,
                height: width * 0.06,
                decoration: BoxDecoration(
                  color: AppColors.primary, // Background color
                  shape: BoxShape.circle, // Shape of the container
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
      ),
    );
  }

  Widget ChoosePhotoTile(double height, double width) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(width * 0.02),
        border: Border.all(color: AppColors.border),
      ),
      padding: EdgeInsets.symmetric(
          vertical: height * 0.014, horizontal: width * 0.04),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MySFText(
            text: 'Choose a photo',
            fontSize: width * 0.042,
            fontWeight: FontWeight.w500,
            color: AppColors.white,
          ),
          Icon(
            Icons.add,
            size: width * 0.05,
            color: AppColors.white,
          ),
        ],
      ),
    );
  }
}

class UploadGuidelines extends StatelessWidget {
  const UploadGuidelines({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Upload Guidelines :",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.close,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.circle, color: Colors.white, size: 8),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Community Standards Apply : Keep it respectful and safe.",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.circle, color: Colors.white, size: 8),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Photo Limits : Minimum 1 photo, up to 9 photos allowed.",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
