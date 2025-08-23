import 'dart:io';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hooha/modules/home/model/user_model.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart';
import 'package:image_picker/image_picker.dart';

class UpdateImagesController extends GetxController {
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
  Future<void> updateUserImages() async {
    try {
      isLoading.value = true;

      List<Map<String, dynamic>> imageFiles = images.map((file) {
        return {"images": file.path};
      }).toList();

      Map<String, dynamic> body = {
        for (int i = 0; i < deleteImageslist.length; i++)
          'deletedImages[$i]': deleteImageslist[i],
      };

      final response = await profileRepo.updateProfileImages(
        imageFiles,
        body,
      );

      Fluttertoast.showToast(
        msg: response['message'],
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
      );

      images.clear();
      update();
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  var deleteImageslist = <String>[].obs;

  void deleteImage(String imageUrl) {
    String filename = imageUrl.split('/').last;
    if (!deleteImageslist.contains(filename)) {
      deleteImageslist.add(filename);
      update();
    }
    userImageList.value?.data?.images?.remove(imageUrl);
    print("Deleted images list: $deleteImageslist");
  }

  void removeImage(int index) {
    images.removeAt(index);
    update();
  }
}
