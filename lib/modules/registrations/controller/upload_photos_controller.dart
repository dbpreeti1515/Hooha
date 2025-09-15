import 'dart:async';
import 'dart:io';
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
  Timer? _verificationPoller;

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
      print("Image picker is already active.");
      return;
    }
    try {
      _isImagePickerActive = true;

      int selectedImagesCount = imageList.length;
      int remainingSlots = 9 - selectedImagesCount;

      if (remainingSlots <= 0) {
        print("You can only select a maximum of 9 images.");
        return;
      }

      final List<XFile>? pickedImages = await picker.pickMultiImage();

      if (pickedImages != null && pickedImages.isNotEmpty) {
        List<File> filesToAdd = pickedImages
            .take(remainingSlots)
            .map((xfile) => File(xfile.path))
            .toList();

        imageList.addAll(filesToAdd);
      }
    } catch (e) {
      print("Error picking images: $e");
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

        context.loaderOverlay.hide();

        // Open WebView
        final result = await context.push(
          AppRoutes.veriffWebViewScreen,
          extra: {"sessionUrl": sessionUrl},
        );

        if (result == true) {
          print("✅ WebView closed, start polling...");
          startVerificationPolling(context);
        } else {
          print("❌ Verification WebView cancelled");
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

  // 🔄 Polling Veriff status every 10s
  void startVerificationPolling(BuildContext context) {
    // Cancel any old poller
    _verificationPoller?.cancel();

    _verificationPoller =
        Timer.periodic(const Duration(seconds: 10), (timer) async {
      print("🔄 Checking verification status...");

      try {
        String? userId = await pref.getUserId();
        if (userId == null || userId.isEmpty) {
          timer.cancel();
          _verificationPoller = null;
          return;
        }

        final response = await repo.getVerifyStatus(id: userId);
        final value = VerificationModel.fromJson(response);

        if (value.status == true && value.data?.isVeriffVerified != null) {
          final result = value.data!.isVeriffVerified;

          if (result == true) {
            print("✅ Verification successful!");
            timer.cancel();
            _verificationPoller = null;

            if (context.mounted) {
              context.loaderOverlay.hide();
              context.pop(); // Close current screen/dialog
            }
          } else {
            print("⚠️ Still not verified yet...");
          }
        }
      } catch (e) {
        print("❌ Error while polling: $e");
      }
    });
  }

  // Manual one-time check
  Future<void> geVerificationStatus(BuildContext context) async {
  try {
    context.loaderOverlay.show();

    String? userId = await pref.getUserId();
    if (userId == null || userId.isEmpty) {
      context.loaderOverlay.hide();
      return;
    }

    final response = await repo.getVerifyStatus(id: userId);
    final value = VerificationModel.fromJson(response);

    if (value.status == true && value.data?.isVeriffVerified != null) {
      final result = value.data?.isVeriffVerified;

      if (result == true) {
        isUserVerified.value = true; // ✅ Mark verified
        print("✅ Verification completed successfully");
      } else {
        isUserVerified.value = false;
        print("❌ Verification failed or not completed yet");
      }
    }
    context.loaderOverlay.hide();
  } catch (e, s) {
    context.loaderOverlay.hide();
    print("❌ Error: $e");
    print(s);
  }
}


  @override
  void onClose() {
    _verificationPoller?.cancel();
    super.onClose();
  }
}


// import 'dart:io';
// import 'package:go_router/go_router.dart';
// import 'package:hooha/modules/registrations/models/verification_model.dart';
// import 'package:hooha/routes/app_pages.dart';
// import 'package:loader_overlay/loader_overlay.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:hooha/data/datasources/local/user_prefrence.dart';
// import 'package:hooha/modules/registrations/auth/registration_repo.dart';
// import 'package:hooha/modules/registrations/models/create_session_model.dart';
// import 'package:image_picker/image_picker.dart';
// import '../view/screen/upload_photos_screen.dart';

// class UploadPhotosController extends GetxController {
//   ImagePicker picker = ImagePicker();
//   RxList<File> imageList = <File>[].obs;
//   bool _isImagePickerActive = false;
//   RxList<File> get selectedImagesList => imageList;
//   final UserPreferences pref = UserPreferences();
//   final RegistrationRepo repo = RegistrationRepo();


//   void showBottomSheet() {
//     Get.bottomSheet(
//       UploadGuidelines(),
//       backgroundColor: Colors.black,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       isScrollControlled: true,
//     );
//   }

//   Future<void> pickMultipleImages() async {
//     // Check if image picker is already active
//     if (_isImagePickerActive) {
//       print("Image picker is already active.");
//       return;
//     }
//     try {
//       _isImagePickerActive = true; // Set the flag to true
//       // Count how many images have already been selected (i.e., are not null)

//       int selectedImagesCount = imageList.length;

//       // Calculate how many more images can be selected
//       int remainingSlots = 9 - selectedImagesCount;

//       if (remainingSlots <= 0) {
//         print("You can only select a maximum of 9 images.");
//         return;
//       }

//       // Pick multiple images
//       final List<XFile>? pickedImages = await picker.pickMultiImage();

//       if (pickedImages != null && pickedImages.isNotEmpty) {
//         // Trim the selected images to the available remaining slots
//         List<File> filesToAdd = pickedImages
//             .take(remainingSlots)
//             .map((xfile) => File(xfile.path))
//             .toList();

//         imageList.addAll(filesToAdd);
//       }
//     } catch (e) {
//       print("Error picking images: $e");
//     } finally {
//       _isImagePickerActive =
//           false; // Reset the flag after image picking is done
//     }
//   }

//   void removeImage(int index) {
//     if (index >= 0 && index < imageList.length) {
//       imageList.removeAt(index);
//     }
//   }

//   void updateImage(int index, File newImage) {
//     if (index >= 0 && index < imageList.length) {
//       imageList[index] = newImage;
//     }
//   }

// // for Verrif
// Future<void> startVerificationFlow(BuildContext context) async {
//   try {
//     context.loaderOverlay.show();

//     String? userId = await pref.getUserId();
//     print('******************** $userId');
//     if (userId == null || userId.isEmpty) {
//       context.loaderOverlay.hide();
//       return;
//     }

//     final response = await repo.createVerrifSession({"userId": userId});
//     final value = CreateSessionModel.fromJson(response);

//     if (value.status == true && value.data?.sessionUrl != null) {
//       final sessionUrl = value.data!.sessionUrl!;
//       print('************************** $sessionUrl');
//       print('************************** $response');

//       context.loaderOverlay.hide();

//       // 🚀 WebView screen open
//       final result = await context.push(
//         AppRoutes.veriffWebViewScreen,
//         extra: {"sessionUrl": sessionUrl},
//       );

//       if (result == true) {
//         print("✅ Verification completed successfully");
//         context.pop(); // dialog close
//       } else {
//         print("❌ Verification failed or cancelled");
//       }
//     } else {
//       context.loaderOverlay.hide();
//     }
//   } catch (e, s) {
//     context.loaderOverlay.hide();
//     print("❌ Error: $e");
//     print(s);
//   }
// }

// // for getting a status and remove pop upif approved
// Future<void> geVerificationStatus(BuildContext context) async {
//   try {
//     context.loaderOverlay.show();

//     String? userId = await pref.getUserId();
//     if (userId == null || userId.isEmpty) {
//       context.loaderOverlay.hide();
//       return;
//     }

//     final response = await repo.getVerifyStatus(id: userId);
//     final value = VerificationModel.fromJson(response);
//     if (value.status == true && value.data?.isVeriffVerified != null) {
//       context.loaderOverlay.hide();
//       final result = value.data?.isVeriffVerified;

//       if (result == true) {
//         print("✅ Verification completed successfully");
//         context.pop();
//       } else {
//         print("❌ Verification failed or cancelled");
//       }
//     } else {
//       context.loaderOverlay.hide();
//     }
//   } catch (e, s) {
//     context.loaderOverlay.hide();
//     print("❌ Error: $e");
//     print(s);
//   }
// }
// }
