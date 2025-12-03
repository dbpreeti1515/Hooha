import 'dart:io';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/registrations/view/widget/verrif_dialog.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart';
import 'package:hooha/utils/subscription_manage_utils.dart';
import '../../../../routes/app_pages.dart';
import '../../../../utils/common/custom_elevated_button.dart';
import '../../../../utils/components/AppBar/common_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../controller/reg_controller.dart';
import '../../controller/upload_photos_controller.dart';
import '../widget/max_photo_bottom_sheet.dart';

class UploadPhotosScreen extends StatefulWidget {
  final String originBack;
  const UploadPhotosScreen({super.key, required this.originBack});

  @override
  State<UploadPhotosScreen> createState() => _UploadPhotosScreenState();
}

class _UploadPhotosScreenState extends State<UploadPhotosScreen> {
  final UploadPhotosController controller = Get.put(UploadPhotosController());

  final AppStatusController appStatusController = Get.find();

  final RegController regController = Get.find();
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());

  // this is for verrif
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //     await controller.getVerificationStatus(context);
  //     if (!controller.isUserVerified.value) {
  //       showVerrifDialogue(
  //         context,
  //         confirmTap: () {
  //           controller.startVerificationFlow(context);
  //           print("Verification flow started");
  //         },
  //       );
  //     } else {
  //       print("✅ User already verified, skip dialog");
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    final appStatus = appStatusController.appStatus.value?.data?.appStatus;
    return SafeArea(
      child: PopScope(
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) {
            if (widget.originBack == "paymentSuccess") {
              Fluttertoast.showToast(msg: "You can't go back from here after payment success");
            } else {
              context.pop();
            }
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: CommonAppBar(
              title: " ",
              showBack: true,
              onBackPress: widget.originBack == "paymentSuccess"
                  ? () {
                      Fluttertoast.showToast(
                          msg:
                              "You can't go back from here after payment success");
                    }
                  : () {
                      context.pop();
                    }),
          body: Center(
            child: SizedBox(
              width: width * 0.9,
              child: Column(
                children: [
                  Row(
                    children: [
                      MyMarkoOneText(
                        text: "Say Cheese!",
                        fontSize: AppSizer.fontSize22,
                        color: AppColors.white,
                      ),
                      SizedBox(width: AppSizer.horizontal10),
                      SvgPicture.asset(
                        AppSvg.ic_camera,
                        width: AppSizer.width * 0.03,
                        height: AppSizer.height * 0.03,
                      ),
                    ],
                  ),
                  // SizedBox(height: AppSizer.vertical5),
                  Obx(() {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: MySFText(
                        text: appStatus == true
                            ? "Add a photo so people know it’s really you — it only takes a sec! (Required for app functionality)"
                            : "Add a photo so people know it’s really you — it only takes a sec! (You can add up to ${SubscriptionManageUtils.getMaxImages(currentUserController.userModel.value?.data?.planName)} photos in ${currentUserController.userModel.value?.data?.planName} Plan)",
                        fontSize: AppSizer.fontSize14,
                        color: AppColors.white,
                      ),
                    );
                  }),
                  SizedBox(height: AppSizer.vertical10),
                  SingleChildScrollView(
                    child: Obx(
                      () => controller.imageList.isEmpty
                          ? InkWell(
                              onTap: () => controller.pickMultipleImages(),
                              child: ChoosePhotoTile(height, width),
                            )
                          : Column(
                              children: [
                                SizedBox(
                                  height: height * 0.6,
                                  // width: double.infinity,
                                  child: GridView.builder(
                                    padding: EdgeInsets.zero,
                                    // physics: NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      childAspectRatio: width * 0.0019,
                                      crossAxisSpacing: width * 0.05,
                                      mainAxisSpacing: width * 0.05,
                                      crossAxisCount: 3,
                                    ),
                                    itemCount: 10,
                                    itemBuilder: (context, index) {
                                      return Obx(() {
                                        if (index < controller.imageList.length) {
                                          return InkWell(
                                            onTap: () {
                                              context.push(
                                                  AppRoutes.IMAGE_ENHANCE_SCREEN,
                                                  extra: {
                                                    "initialImage": controller
                                                        .imageList[index],
                                                    "imageIndex": index
                                                  });
                                            },
                                            child: CustomePhotoContainerWithImage(
                                                height, width, index),
                                          );
                                        } else {
                                          return InkWell(
                                            onTap: () {
                                              controller.pickMultipleImages();
                                            },
                                            child: CustomePhotoContainer(
                                                height, width),
                                          );
                                        }
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(height: height * 0.02),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(
                width * 0.05,
              ),
              child: CustomElevatedButton(
                text: 'Upload Photos',
                onPressed: () {
                  regController.imageList = controller.selectedImagesList;
        
                  final planName =
                      currentUserController.userModel.value?.data?.planName;
                  final maxAllowed =
                      SubscriptionManageUtils.getMaxImages(planName);
        
                  log("first name : ${regController.firstNameController.text}");
                  log("last name : ${regController.lastNameController.text}");
                  log("gender : ${regController.isMale.value}, ${regController.isFemale.value}, ${regController.isOthers.value}");
                  log("nationality : ${regController.selectedNationality.value}");
        
                  // Validate based on plan
                  if (controller.imageList.isEmpty) {
                    Fluttertoast.showToast(msg: "Please select at least 1 image");
                  } else if (controller.selectedImagesList.length <= maxAllowed) {
                    context.push(AppRoutes.HOBBIES_SCREEN);
                  }
                  //  else if (appStatus == true) {
                  //   context.push(AppRoutes.HOBBIES_SCREEN);
                  // }
                  else {
                    maxPhotoBottomSheet(
                      context,
                      type: 'pics',
                      count: maxAllowed,
                      selectedCount:
                          controller.selectedImagesList.length.toString(),
                      onTap: () {
                        context.pop();
                        context.push(
                          AppRoutes.SUBSCRIPTION_SCREEN,
                          extra: {
                            "origin": "upload_photos",
                          },
                        );
                        log("token in photos screen ${UserPreferences().getToken()}");
                      },
                      gotItOnTap: () {
                        context.pop();
                        context.push(AppRoutes.SUBSCRIPTION_SCREEN, extra: {
                          "origin": "upload_photos",
                        });
                      },
                    );
                  }
                },
              ),
            ),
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
              File(controller.imageList[index].path),
              fit: BoxFit.cover,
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
