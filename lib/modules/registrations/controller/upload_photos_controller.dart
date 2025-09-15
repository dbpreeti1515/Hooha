import 'dart:io';
import 'package:go_router/go_router.dart';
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
  final UserPreferences pref = UserPreferences();
  final RegistrationRepo repo = RegistrationRepo();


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
    // Check if image picker is already active
    if (_isImagePickerActive) {
      print("Image picker is already active.");
      return;
    }
    try {
      _isImagePickerActive = true; // Set the flag to true
      // Count how many images have already been selected (i.e., are not null)

      int selectedImagesCount = imageList.length;

      // Calculate how many more images can be selected
      int remainingSlots = 9 - selectedImagesCount;

      if (remainingSlots <= 0) {
        print("You can only select a maximum of 9 images.");
        return;
      }

      // Pick multiple images
      final List<XFile>? pickedImages = await picker.pickMultiImage();

      if (pickedImages != null && pickedImages.isNotEmpty) {
        // Trim the selected images to the available remaining slots
        List<File> filesToAdd = pickedImages
            .take(remainingSlots)
            .map((xfile) => File(xfile.path))
            .toList();

        imageList.addAll(filesToAdd);
      }
    } catch (e) {
      print("Error picking images: $e");
    } finally {
      _isImagePickerActive =
          false; // Reset the flag after image picking is done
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

// for Verrif
Future<void> startVerificationFlow(BuildContext context) async {
  try {
    context.loaderOverlay.show();

    String? userId = await pref.getUserId();
    print('******************** $userId');
    if (userId == null || userId.isEmpty) {
      context.loaderOverlay.hide();
      return;
    }

    final response = await repo.createVerrifSession({"userId": userId});
    final value = CreateSessionModel.fromJson(response);

    if (value.status == true && value.data?.sessionUrl != null) {
      final sessionUrl = value.data!.sessionUrl!;
      print('************************** $sessionUrl');
      print('************************** $response');

      // ✅ Loader hide karo jaise hi tumhe URL mil jaye
      context.loaderOverlay.hide();

      // 🚀 WebView screen open
      final result = await context.push(
        AppRoutes.veriffWebViewScreen,
        extra: {"sessionUrl": sessionUrl},
      );

      if (result == true) {
        print("✅ Verification completed successfully");
        context.pop(); // dialog close
      } else {
        print("❌ Verification failed or cancelled");
      }
    } else {
      context.loaderOverlay.hide();
    }
  } catch (e, s) {
    context.loaderOverlay.hide();
    print("❌ Error: $e");
    print(s);
  }
}


}
