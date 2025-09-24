import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../forDeployment/app_controller/app_status_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import '../widgets/text_field_naviation.dart';

class ProfileSettingScreen extends StatelessWidget {
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());
  final AppStatusController appStatusController = Get.find();
  ProfileSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    final appStatus = appStatusController.appStatus.value?.data?.appStatus;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: CustomAppBar(
            title: "Profile Setting", isBackIcon: true, context: context, ),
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
                      final user = currentUserController.userModel.value;
      
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: height * 0.021),
                          // Profile fields
                          customTextFieldWithNavigation(
                            title: "Personal Details",
                            subtitle: user?.data?.name.toString() ?? '',
                            context: context,
                            navigateToScreen: AppRoutes.updatePersonalDetail,
                            onTap: () =>
                                context.push(AppRoutes.updatePersonalDetail),
                          ),
                          customTextFieldWithNavigation(
                            title: "Bio",
                            subtitle: user?.data?.bio.toString() ?? '',
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_BIO_SCREEN,
                            onTap: () =>
                                context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          ),
                          customTextFieldWithNavigation(
                            title: "Job",
                            subtitle: user?.data?.job.toString() ?? '',
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_JOB_SCREEN,
                            onTap: () =>
                                context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          ),
                          customTextFieldWithNavigation(
                            title: "Update Media",
                            subtitle:
                                "Uploaded Images : ${user?.data?.images?.length}",
                            context: context,
                            navigateToScreen: AppRoutes.updateImagesScreen,
                            onTap: () =>
                                context.push(AppRoutes.updatePersonalDetail),
                          ),
                          customTextFieldWithNavigation(
                            title: "Hobbies",
                            subtitle:
                                user?.data?.hobbies?.join(", ") ?? "No hobbies",
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_HOBBIES_SCREEN,
                            onTap: () =>
                                context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          ),
                          if (appStatus == false) ...[
                            customTextFieldWithNavigation(
                              title: "Preferences",
                              subtitle: "${user?.data?.partnerPreferences!.gender!
                                      .join(' , ') }, ${user?.data?.partnerPreferences!.countries!.join(' , ')}",
                              context: context,
                              navigateToScreen: AppRoutes.UPDATE__GENDER_SCREEN,
                              onTap: () =>
                                  context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                            ),
                          ],
                          customTextFieldWithNavigation(
                            title: "Education Level",
                            subtitle: user?.data?.educationLevel.toString() ?? '',
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_EDUCATION_SCREEN,
                            onTap: () =>
                                context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          ),
                          // customTextFieldWithNavigation(
                          //   title: "Date of Birth",
                          //   subtitle: user?.data?.dob.toString() ?? '',
                          //   context: context,
                          //   navigateToScreen: AppRoutes.UPDATE_DOB_SCREEN,
                          //   onTap: () =>
                          //       context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          // ),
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
      ),
    );
  }

  Widget customePhotoContainer(double height, double width) {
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

  Widget customePhotoContainerWithImage(
    double height,
    double width,
    int index, {
    required dynamic imageSource,
    bool showDelete = false,
    VoidCallback? onDelete,
  }) {
    final border = BorderRadius.circular(width * 0.04);
    Widget imageChild;
    if (imageSource == null) {
      imageChild = Container(
        color: Colors.grey.shade200,
        height: height * 0.2,
        width: width * 0.3,
        child: Icon(Icons.broken_image, size: width * 0.08, color: Colors.grey),
      );
    } else if (imageSource is String) {
      imageChild = Image.network(
        imageSource,
        fit: BoxFit.cover,
        height: height * 0.2,
        width: width * 0.3,
        errorBuilder: (_, __, ___) => Container(
          color: Colors.grey.shade200,
          alignment: Alignment.center,
          child:
              Icon(Icons.broken_image, size: width * 0.08, color: Colors.grey),
        ),
      );
    } else if (imageSource is XFile) {
      imageChild = Image.file(
        File(imageSource.path),
        fit: BoxFit.cover,
        height: height * 0.2,
        width: width * 0.3,
      );
    } else {
      imageChild = SizedBox.shrink();
    }
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: border,
      ),
      child: Stack(
        children: [
          ClipRRect(borderRadius: border, child: imageChild),
          if (showDelete)
            Positioned(
              top: 4,
              right: 4,
              child: InkWell(
                onTap: onDelete,
                child: Container(
                  width: width * 0.06,
                  height: width * 0.06,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close,
                      color: Colors.white, size: width * 0.045),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget choosePhotoTile(double height, double width) {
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
