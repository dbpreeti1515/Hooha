import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../profile/view/screens/upload_photos_screen.dart';

class ProfileSettingScreenController extends GetxController {
// --------------------- Variables -----------------------
  RxBool isLoading = false.obs;

// --------------------- Reaction user Object ----------------------
  // var profileSettingUser = Rxn<ProfileSettingModel>();

  @override
  void onInit() async {
    super.onInit();
    for (int i = 0; i <= 8; i++) {
      imageList.add(Rx<XFile?>(null));
    }
  }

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

  ImagePicker picker = ImagePicker();
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;
  bool _isImagePickerActive = false;

  Future<void> pickMultipleImages() async {
    if (_isImagePickerActive) {
      print("Image picker is already active.");
      return;
    }
    try {
      _isImagePickerActive = true;

      int selectedImagesCount =
          imageList.where((element) => element.value != null).length;

      int remainingSlots = 9 - selectedImagesCount;

      if (remainingSlots <= 0) {
        print("You can only select a maximum of 9 images.");
        return;
      }

      final List<XFile>? pickedImages = await picker.pickMultiImage();
      if (pickedImages != null && pickedImages.isNotEmpty) {
        List<XFile> imagesToAdd = pickedImages.take(remainingSlots).toList();

        int index = 0;
        // Fill the empty slots in imageList with the selected images
        for (int i = 0; i < imageList.length; i++) {
          if (imageList[i].value == null && index < imagesToAdd.length) {
            imageList[i].value = imagesToAdd[index];
            index++;
          }
        }
      }
    } catch (e) {
      print("Error picking images: $e");
    } finally {
      _isImagePickerActive =
          false; // Reset the flag after image picking is done
    }
  }

  void removeImage(int index) {
    imageList[index].value = null;
  }

  RxList<Rx<XFile?>> get selectedImagesList {
    RxList<Rx<XFile?>> list;
    list = imageList.where((element) => element.value != null).toList().obs;
    return list;
  }
}
