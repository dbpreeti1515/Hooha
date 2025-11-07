// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/registrations/models/verification_model.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/modules/registrations/auth/registration_repo.dart';
import 'package:hooha/modules/registrations/models/create_session_model.dart';
import 'package:image_picker/image_picker.dart';
import '../view/screen/upload_photos_screen.dart';

class UploadPhotosController extends GetxController {
  ImagePicker picker = ImagePicker();
  RxList<File> imageList = <File>[].obs;
  bool _isImagePickerActive = false;
  RxList<File> get selectedImagesList => imageList;
  RxBool isUserVerified = false.obs;

  final UserPreferences pref = UserPreferences();
  final RegistrationRepo repo = RegistrationRepo();

  /// Polling timer for Veriff status
  // Timer? _verificationPoller; if pooling needed

  void showBottomSheet() {
    Get.bottomSheet(
      UploadGuidelines(),
      backgroundColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isScrollControlled: true,
    );
  }

  Future<void> pickMultipleImages() async {
    if (_isImagePickerActive) {
      log("Image picker is already active.");
      return;
    }
    try {
      _isImagePickerActive = true;

      int selectedImagesCount = imageList.length;
      int remainingSlots = 10 - selectedImagesCount;

      if (remainingSlots <= 0) {
        log("You can only select a maximum of 10 images.");
        return;
      }

      final List<XFile> pickedImages = await picker.pickMultiImage();

      if (pickedImages != null && pickedImages.isNotEmpty) {
        List<File> filesToAdd = pickedImages
            .take(remainingSlots)
            .map((xfile) => File(xfile.path))
            .toList();

        imageList.addAll(filesToAdd);
      }
    } catch (e) {
      log("Error picking images: $e");
    } finally {
      _isImagePickerActive = false;
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < imageList.length) {
      imageList.removeAt(index);
    }
  }

  void updateImage(int index, File newImage) {
    if (index >= 0 && index < imageList.length) {
      imageList[index] = newImage;
    }
  }

  // 🚀 Create Veriff session & open WebView
  Future<void> startVerificationFlow(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      String? userId = await pref.getUserId();
      log('******************** $userId');
      if (userId == null || userId.isEmpty) {
        context.loaderOverlay.hide();
        return;
      }

      final response = await repo.createVerrifSession({"userId": userId});
      final value = CreateSessionModel.fromJson(response);

      if (value.status == true && value.data?.sessionUrl != null) {
        final sessionUrl = value.data!.sessionUrl!;
        log('************************** $sessionUrl');
        log('************************** $response');

        context.loaderOverlay.hide();

        // Open WebView
        final result = await context.push(
          AppRoutes.veriffWebViewScreen,
          extra: {"sessionUrl": sessionUrl},
        );

        if (result == true) {
          log("✅ WebView closed, start polling...");
          await getVerificationStatus(context);
          if (isUserVerified.value == true) {
            if (context.mounted) {
              Fluttertoast.showToast(msg: "Verification completed successfully");
              Future.delayed(const Duration(seconds: 2), () {
                context.pop();
              });
            }
          }else{
              Fluttertoast.showToast(msg: "Verification Failed/Rejected , Please try again");
          }
        } else {
          log("❌ Verification WebView cancelled or failed");
        }
      } else {
        context.loaderOverlay.hide();
      }
    } catch (e, s) {
      context.loaderOverlay.hide();
      log("❌ Error: $e $s");
    }
  }

  // void startVerificationPolling(BuildContext context) {
  //   log("🔄 Checking verification status...");

  //   _verificationPoller?.cancel();

  //   _verificationPoller =
  //       Timer.periodic(const Duration(seconds: 10), (timer) async {
  //     log("🔄 Checking verification status...");

  //     try {
  //       String? userId = await pref.getUserId();
  //       if (userId == null || userId.isEmpty) {
  //         timer.cancel();
  //         _verificationPoller = null;
  //         return;
  //       }

  //       final response = await repo.getVerifyStatus(id: userId);
  //       final value = VerificationModel.fromJson(response);

  //       if (value.status == true && value.data?.isVeriffVerified != null) {
  //         final result = value.data!.isVeriffVerified;

  //         if (result == true) {
  //           log("✅ Verification successful!");
  //           timer.cancel();
  //           _verificationPoller = null;
  //           if (context.mounted) {
  //             context.loaderOverlay.hide();
  //             context.pop();
  //           }
  //         }else if(result == false){
  //              log("✅ Verification Failed!");
  //           timer.cancel();
  //           _verificationPoller = null;
  //           if (context.mounted) {
  //             context.loaderOverlay.hide();
  //         }
  //         }
  //          else {
  //           print("⚠️ Still not verified yet...");
  //         }
  //       }
  //     } catch (e) {
  //       log("❌ Error while polling: $e");
  //     }
  //   });
  // }

  // Manual one-time check
  Future<void> getVerificationStatus(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      String? userId = await pref.getUserId();
      if (userId == null || userId.isEmpty) {
        context.loaderOverlay.hide();
        return;
      }

      final response = await repo.getVerifyStatus(id: userId);
      final value = VerificationModel.fromJson(response);
      log('*************************** Verification Status ${value.data?.isVeriffVerified}');

      if (value.status == true && value.data?.isVeriffVerified != null) {
        final result = value.data?.isVeriffVerified;

        if (result == true) {
          isUserVerified.value = true;
          log("✅ Verification completed successfully");
          // context.pop();
        } else {
          isUserVerified.value = false;
          log("❌ Verification failed or not completed yet");
        }
      }
      context.loaderOverlay.hide();
    } catch (e, s) {
      context.loaderOverlay.hide();
      log("❌ Error: $e $s");
    }
  }
}
