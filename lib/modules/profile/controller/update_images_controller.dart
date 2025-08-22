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

  //******************************************* New Data******************* */

  // ******************** variables ***********************
  // var images = <File>[].obs;
  var userImageList = Rx<UserModel?>(null);

//------------------------- Dependency Injection ----------------------
  final ProfileRepo profileRepo = ProfileRepo();

  Future<void> pickMultipleImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
      images.refresh();
      update();
      print(
          "images listtttttttttttttttttttttttttttttttttttttttttttttttttttttttt: $images");
    }
  }

  void removeImages(int index) {
    images.removeAt(index);
    update();
  }

  Future<void> updateUserImages() async {
    try {
      isLoading.value = true;
      List<Map<String, dynamic>> imageFiles = images.map((file) {
        return {"images": file.path}; // :point_left: Match your API field key
      }).toList();
      Map<String, dynamic> body = {
        for (int i = 0; i < deleteImageslist.length; i++)
          'deletedImages[$i]': deleteImageslist[i],
      };
      // Call API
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
      // log("------------------------- :green_heart::yellow_heart::green_heart:  ${response['message']}");
      images.clear();
      update();
    } catch (e) {
      // log(e.toString(), error: e, stackTrace: stackTrace);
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
    }
    userImageList.value?.data?.images!.remove(imageUrl);
    update();
    print(
        "Deleted images list (filenames only)8888888888888888888888888888888888888888888888: $deleteImageslist");
  }

  ///-------------------------------------------------------Helper Function -----------------------------------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
      images.refresh();
      update();
      print(
          "images listtttttttttttttttttttttttttttttttttttttttttttttttttttttttt: $images");
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
    update();
  }
}
