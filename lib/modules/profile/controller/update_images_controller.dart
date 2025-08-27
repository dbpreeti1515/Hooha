import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/home/model/user_model.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';

class UpdateImagesController extends GetxController {
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();
  // --------------------- Variables -----------------------
  RxBool isLoading = false.obs;
  var images = <File>[].obs;
  var updateLoading = false.obs;

  var userImageList = Rx<UserModel?>(null);

  final ProfileRepo profileRepo = ProfileRepo();

  int get totalImagesCount {
    final apiCount = userImageList.value?.data?.images?.length ?? 0;
    return apiCount + images.length;
  }

  Future<void> pickMultipleImage() async {
    if (totalImagesCount >= 9) {
      Fluttertoast.showToast(msg: "You can upload up to 9 photos only");
      return;
    }

    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();

    if (pickedFiles.isNotEmpty) {
      final allowedSlots = 9 - totalImagesCount;
      final filesToAdd =
          pickedFiles.take(allowedSlots).map((e) => File(e.path)).toList();

      images.addAll(filesToAdd);
      update();
      print("Picked multiple images list: $images");
    }
  }

  void removeImages(int index) {
    images.removeAt(index);
    update();
  }

  /// ✅ Upload API call

  Future<void> updateUserImages(BuildContext context) async {
    try {
      if (!context.mounted) return; // check if widget is still active
      context.loaderOverlay.show();

      final imageFiles = images.map((file) => {"images": file.path}).toList();
      final response = await profileRepo.updateProfileImages(files: imageFiles);

      if (response['status'] == true) {
        Fluttertoast.showToast(
          msg: response['message'] ?? "Images updated",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
        );

        // ✅ Extract new images from API
        final newImages = List<String>.from(response['data'] ?? []);

        if (userImageList.value != null) {
          final updatedUser = userImageList.value!;
          updatedUser.data?.images = newImages;
          userImageList.value = updatedUser;
          userImageList.refresh();
        } else {
          userImageList.value = UserModel.fromJson({
            "status": true,
            "message": response['message'],
            "data": {
              "images": newImages,
            }
          });
        }

        images.clear();
        update();
        await currentUserController.getCurrentUser();

        // ✅ Hide loader before navigating
        if (context.mounted) context.loaderOverlay.hide();

        // ✅ Pop only after hiding loader
        if (context.mounted) context.pop();
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(
            msg: response['message'] ?? "Upload failed",
            toastLength: Toast.LENGTH_SHORT,
          );
          context.loaderOverlay.hide();
        }
      }
    } catch (e) {
      print("⚠️ updateUserImages error: $e");
      if (context.mounted) {
        Fluttertoast.showToast(msg: "Error: ${e.toString()}");
        context.loaderOverlay.hide();
      }
    }
  }

  Future<void> deleteUserImages(BuildContext context, String imageUrl) async {
    try {
      // Loader dikhana optional hai
      if (context.mounted) context.loaderOverlay.show();

      final body = {
        "imagePath": imageUrl, // API expects full path
      };

      final response = await profileRepo.deleteImages(body);

      if (response['status'] == true) {
        // ✅ Local list se remove karo
        userImageList.value?.data?.images?.remove(imageUrl);
        userImageList.refresh();
        Fluttertoast.showToast(msg: response['message'] ?? "Image deleted");
        await currentUserController.getCurrentUser();
      }
    } catch (e) {
      return print(e.toString());
    } finally {
      context.loaderOverlay.hide();
    }
  }

  var deleteImageslist = <String>[].obs;

  // void deleteImage(String imageUrl) {
  //   String filename = imageUrl.split('/').last;
  //   if (!deleteImageslist.contains(filename)) {
  //     deleteImageslist.add(filename);
  //     update();
  //   }
  //   userImageList.value?.data?.images?.remove(imageUrl);
  //   print("Deleted images list: $deleteImageslist");
  // }

  void removeImage(int index) {
    images.removeAt(index);
    update();
  }
}
