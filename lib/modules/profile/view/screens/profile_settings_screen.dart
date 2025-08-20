import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/controller/profile_setting_screen_controller.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../widgets/text_field_naviation.dart';

class ProfileDetailsScreen extends StatelessWidget {
  final ProfileSettingScreenController controller =
      Get.put(ProfileSettingScreenController());

  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();

  ProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    final user = currentUserController.userModel.value;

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

                  child: Obx(
                    () { controller
                        .imageList[0];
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
                        // At the top of your widget tree (so whole grid rebuilds when imageList changes)
                        Obx(() {
                          final apiImages = (user?.data?.images ?? [])
                              .where((u) => u.isNotEmpty)
                              .toList(); // List<String>
                          final pickedFiles = controller.imageList
                              .map((rx) => rx.value)
                              .whereType<XFile>()
                              .toList(); // List<XFile>

                          // Build slots fresh each rebuild
                          final List<dynamic> slots = [
                            ...apiImages,
                            ...pickedFiles
                          ];

                          // Pad with nulls to 9, or trim safely
                          if (slots.length < 9) {
                            slots.addAll(List.filled(9 - slots.length, null));
                          } else if (slots.length > 9) {
                            slots.removeRange(
                                9, slots.length); // only runs if length > 9
                          }

                          return Container(
                            height: height * 0.65,
                            padding: EdgeInsets.all(width * 0.02),
                            child: GridView.builder(
                              padding: EdgeInsets.zero,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: slots.length, // always 9
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: width * 0.03,
                                mainAxisSpacing: width * 0.04,
                                childAspectRatio: width * 0.002,
                              ),
                              itemBuilder: (context, index) {
                                final item = slots[index];

                                if (item is String) {
                                  return KeyedSubtree(
                                    key: ValueKey('net-$item'),
                                    child: customePhotoContainerWithImage(
                                      height,
                                      width,
                                      index,
                                      imageSource: item,
                                      showDelete: false,
                                    ),
                                  );
                                }

                                if (item is XFile) {
                                  return KeyedSubtree(
                                    key: ValueKey('file-${item.path}'),
                                    child: customePhotoContainerWithImage(
                                      height,
                                      width,
                                      index,
                                      imageSource: item,
                                      showDelete: true,
                                      onDelete: () {
                                        controller.imageList.removeWhere((rx) =>
                                            rx.value?.path == item.path);
                                      },
                                    ),
                                  );
                                }

                                // Empty slot
                                return KeyedSubtree(
                                  key: ValueKey('empty-$index'),
                                  child: InkWell(
                                    onTap: () =>
                                        controller.pickMultipleImages(),
                                    child: customePhotoContainer(height, width),
                                  ),
                                );
                              },
                            ),

                          );
                        }),

                        SizedBox(height: height * 0.01),
                        customTextFieldWithNavigation(
                            itemBuilder: (context, index) {
                              return InkWell(
                                  onTap: () {
                                    controller.pickMultipleImages();
                                  },
                                  child: Obx(
                                        () => controller
                                        .imageList[index] != null
                                        ? CustomePhotoContainerWithImage(
                                        height, width, index)
                                        : CustomePhotoContainer(
                                        height, width),
                                  )
                                // CustomePhotoContainer(height, width)
                              );
                            },
                          ),
                        ),
                        SizedBox(height: height * 0.04),
                        CustomTextFieldWithNavigation(

                          title: "Personal Details",
                          subtitle: user?.data?.name.toString() ?? '',
                          context: context,
                          navigateToScreen: AppRoutes.updatePersonalDetail,
                          onTap: () =>
                              context.push(AppRoutes.updatePersonalDetail),
                        ),

                        Obx(() {
                          final user = currentUserController.userModel.value;
                          return customTextFieldWithNavigation(
                            title: "Bio",
                            subtitle: user?.data?.bio.toString() ?? '',
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_BIO_SCREEN,
                            onTap: () =>
                                context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          );
                        }),

                        Obx(() {
                          final user = currentUserController.userModel.value;
                          return customTextFieldWithNavigation(
                            title: "Job",
                            subtitle: user?.data?.job.toString() ?? '',
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_JOB_SCREEN,
                            onTap: () =>
                                context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          );
                        }),

                        customTextFieldWithNavigation(
                          title: "Hobbies",
                          subtitle:
                              user?.data?.hobbies?.join(", ") ?? "No hobbies",
                          context: context,
                          navigateToScreen: AppRoutes.UPDATE_HOBBIES_SCREEN,
                          onTap: () =>
                              context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        ),

                        // customTextFieldWithNavigation(
                        //   title: "Gender",
                        //   subtitle: user?.data?.gender.toString() ?? '',
                        //   context: context,
                        //   navigateToScreen: AppRoutes.UPDATE__GENDER_SCREEN,
                        //   onTap: () =>
                        //       context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                        // ),

                        Obx(() {
                          final user = currentUserController.userModel.value;
                          return customTextFieldWithNavigation(
                            title: "Education Level",
                            subtitle:
                                user?.data?.educationLevel.toString() ?? '',
                            context: context,
                            navigateToScreen: AppRoutes.UPDATE_EDUCATION_SCREEN,
                            onTap: () =>
                                context.push(AppRoutes.PERSONAL_DETAIL_SCREEN),
                          );
                        }),

                        customTextFieldWithNavigation(
                          title: "Date of Birth",
                          subtitle: user?.data?.dob.toString() ?? '',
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
                child: Center(
                  child: Icon(
                    Icons.close,
                    color: Colors.white,
                    size: width * 0.045,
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
