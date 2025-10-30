import 'dart:developer';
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
  // --------------------- Constants -----------------------
  static const int maxImages = 10;

  // --------------------- Deps ----------------------------
  final CurrentUserController currentUserController = Get.find<CurrentUserController>();
  final ProfileRepo profileRepo = ProfileRepo();

  // --------------------- State ---------------------------
  final isLoading = false.obs;
  final updateLoading = false.obs;

  /// Local images selected but not uploaded yet
  final RxList<File> images = <File>[].obs;

  /// Server user (to access server image URLs)
  final userImageList = Rx<UserModel?>(null);

  // --------------------- Helpers -------------------------
  List<String> get _apiImages => userImageList.value?.data?.images ?? <String>[];
  int get _apiCountStored => _apiImages.length;

  /// Optionally call this once when opening the screen (pass the URLs you're already showing in UI)
  void seedServerImages(List<String> urls) {
    if (userImageList.value == null) {
      // Minimal UserModel with only images; adjust if you prefer to set a full UserModel
      userImageList.value = UserModel.fromJson({
        "status": true,
        "message": "seeded",
        "data": {"images": urls}
      });
    } else {
      final u = userImageList.value!;
      u.data?.images = urls;
      userImageList.value = u;
      userImageList.refresh();
    }
    update();
  }

  int _remainingSlots({int? overrideApiCount}) {
    final apiCount = overrideApiCount ?? _apiCountStored;
    final currentTotal = apiCount + images.length;
    final remain = maxImages - currentTotal;
    return remain < 0 ? 0 : remain;
  }

  // --------------------- Picking -------------------------
  /// If your UI already knows the number of API images visible, pass it via [overrideApiCount].
  Future<void> pickMultipleImage({int? overrideApiCount}) async {
    final remain = _remainingSlots(overrideApiCount: overrideApiCount);

    if (remain <= 0) {
      Fluttertoast.showToast(msg: "You can upload up to $maxImages photos only");
      return;
    }

    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();
    if (pickedFiles.isEmpty) return;

    final selected = pickedFiles.take(remain).map((e) => File(e.path)).toList();
    final droppedCount = pickedFiles.length - selected.length;

    if (selected.isNotEmpty) {
      images.addAll(selected);
      update();
    }

    if (droppedCount > 0) {
      final apiCount = overrideApiCount ?? _apiCountStored;
      final totalAfterAdd = apiCount + images.length;
      log( "Only $maxImages photos allowed in total. ${selected.length} added, $droppedCount ignored. (Now: $totalAfterAdd/$maxImages)");
      // Fluttertoast.showToast(
      //   msg:
      //       "Only $maxImages photos allowed in total. ${selected.length} added, $droppedCount ignored. (Now: $totalAfterAdd/$maxImages)",
      // );
    }
  }

  /// Single file variant (camera/gallery) respecting the cap
  Future<void> pickSingleImage({ImageSource source = ImageSource.gallery, int? overrideApiCount}) async {
    final remain = _remainingSlots(overrideApiCount: overrideApiCount);
    if (remain <= 0) {
      Fluttertoast.showToast(msg: "You can upload up to $maxImages photos only");
      return;
    }

    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked == null) return;

    images.add(File(picked.path));
    update();
  }

  void removeLocalImage(int index) {
    if (index < 0 || index >= images.length) return;
    images.removeAt(index);
    update();
  }

  // --------------------- Upload --------------------------
  Future<void> updateUserImages(BuildContext context) async {
    if (!context.mounted) return;
    if (images.isEmpty) {
      Fluttertoast.showToast(msg: "Please select images to upload.");
      return;
    }

    try {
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

        // Assume API returns the full, latest list of server images
        final newImages = List<String>.from(response['data'] ?? []);
        seedServerImages(newImages); // refresh the source of truth

        images.clear();
        update();

        await currentUserController.getCurrentUser();
        if (context.mounted) context.pop();
      } 
      
    } catch (e) {
      debugPrint("⚠️ updateUserImages error: $e");
      if (context.mounted) {
        Fluttertoast.showToast(
          msg: e.toString().replaceAll('Error During Communication', '').trim(),
        );
      }
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  // --------------------- Delete (Server Image) -----------
  Future<void> deleteUserImages(BuildContext context, String imageUrl) async {
    if (!context.mounted) return;

    try {
      context.loaderOverlay.show();

      final body = {"imagePath": imageUrl};
      final response = await profileRepo.deleteImages(body);

      if (response['status'] == true) {
        // Remove from our local server list immediately
        final current = List<String>.from(_apiImages);
        current.removeWhere((url) => url == imageUrl);
        seedServerImages(current);
        Fluttertoast.showToast(msg: response['message'] ?? "Image deleted");
      } else {
        Fluttertoast.showToast(msg: response['message'] ?? "Delete failed");
      }

      await currentUserController.getCurrentUser();
      update();
    } catch (e) {
      debugPrint("⚠️ deleteUserImages error: $e");
      Fluttertoast.showToast(msg: "Something went wrong. Please try again.");
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

 }
