import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/data/datasources/local/user_prefrence.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart';
import 'package:hooha/routes/app_pages.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';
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

  // ----------------------- dependency Injection---------------------
  final ProfileRepo profileRepo = ProfileRepo();
  final UserPreferences prefs = UserPreferences();

  Future<void> logOutAccount(BuildContext context) async {
    try {
      context.loaderOverlay.show();
      final response = await profileRepo.logOut();

      if (response['status'] == true) {
        await prefs.clearAll();
        prefs.removeIsLoggedIn();
        prefs.removeToken();
        prefs.removeUserData();
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Logout successfully!.',
          backgroundColor: AppColors.background,
          textColor: AppColors.white,
        );
        Get.deleteAll();
        context.go(AppRoutes.SIGNIN_SCREEN);
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        backgroundColor: AppColors.error,
        textColor: AppColors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // ----------------------- Dependency Injection -----------------------
  // final ProfileRepo profileRepo = ProfileRepo();

  // ---------------------- Api calling or Functions -----------------------
  // Future<void> getUserProfileSetting() async {
  //   try {
  //     isLoading.value = true;
  //     final response = await profileRepo.getProfileSetting();
  //     if (response['data'] != null) {
  //       profileSettingUser.value = ProfileSettingModel.fromJson(response);
  //     } else {
  //       throw Exception('Failed to load user data');
  //     }
  //   } catch (e) {
  //     print('Error fetching user data: $e');
  //     rethrow;
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
}
