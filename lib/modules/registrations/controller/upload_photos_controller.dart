import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../models/user_model.dart';
import '../../../repository/auth_repository.dart';
import '../view/screen/upload_photos_screen.dart';

class UploadPhotosController extends GetxController {
  final formKey = GlobalKey<FormState>();
  RxBool isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  RxString selectedGender = ''.obs;
  RxList<String> educations = <String>[].obs;

  bool isProfileComplete = false;

  @override
  void onInit() async {
    super.onInit();

    // Show the bottom sheet when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showBottomSheet();
    });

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

  Future<void> registerUser(GoRouter router) async {
    isLoading.value = true;
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    FirebaseAuthService().registerWithEmail(email, password, router).then(
          (value) {
        isLoading.value = false;
        saveToDatabase();
      },
    ).catchError((e) {
      isLoading.value = false;
      // MySnackBar.showError(message: e.toString());
      print('--------${e.toString()}');
    });
  }

  Future<void> saveToDatabase() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        Map<String, dynamic>? existingUserData =
        userSnapshot.data() as Map<String, dynamic>?;
        // If email already exists, keep the old email value
        String email =
        existingUserData != null && existingUserData['email'] != null
            ? existingUserData['email'] as String
            : emailController.text.trim();

        UserModel userModel = UserModel(
          id: user.uid,
          name: nameController.text.trim(),
          email: email,
          phone: phoneController.text.trim(),
          gender: selectedGender.value,
          dob: '',
          height: 0.0,
          location: '',
          jobDescription: '',
          userDescription: '',
          kids: '',
          isProfileComplete: isProfileComplete,
          describeYourself: [],
          diningRoom: [],
          education: educations,
          ethnicity: [],
          religion: [],
          interest: [],
          photos: [],
        );
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set(userModel.toJson()); // Save user data
        print('User information saved successfully!');
      } else {
        print('No authenticated user found.');
        // MySnackBar.showError(message: 'No authenticated user found.');
        // isLoading.value = false;
      }
    } catch (e) {
      print(e.toString());
      print('Error saving user data: $e');
      // MySnackBar.showError(message: 'Error saving user data: $e');
      // isLoading.value = false;
    }
  }

  var minDistanceRange = 15.0.obs;
  var maxDistanceRange = 30.0.obs;
  var minAgeRange = 20.0.obs;
  var maxAgeRange = 40.0.obs;
  var minHeightRange = 20.0.obs;
  var maxHeightRange = 40.0.obs;

  void updateRange(double min, double max) {
    minAgeRange.value = min;
    maxAgeRange.value = max;
  }

  void updateHeightRange(double min, double max) {
    minHeightRange.value = min;
    maxHeightRange.value = max;
  }

  void updateDistanceRange(double minValue, double maxValue) {
    minDistanceRange.value = minValue;
    maxDistanceRange.value = maxValue;
  }

  RxList<String> selectedEthnicities = <String>[].obs;
  RxBool showAllEthnicity = false.obs;
  RxBool preferEthnicity = false.obs;
  RxBool otherEthnicity = false.obs;

  void addOrRemoveEthnicity(String ethnicity) {
    if (selectedEthnicities.contains(ethnicity)) {
      selectedEthnicities.remove(ethnicity);
    } else if (selectedEthnicities.length < 5) {
      selectedEthnicities.add(ethnicity);
      preferEthnicity.value = false;
    }
  }

  bool isEthnicitySelected(String ethnicity) {
    return selectedEthnicities.contains(ethnicity);
  }

  void changePreference() {
    preferEthnicity.value = !preferEthnicity.value;
    if (preferEthnicity.value) {
      selectedEthnicities.clear();
      if (showAllEthnicity.value) {
        showAllEthnicity.value = false;
      }
    }
  }

  void selectOther() {
    otherEthnicity.value = !otherEthnicity.value;
    if (otherEthnicity.value) {
      // selectedEthnicity.value = '';
      if (preferEthnicity.value && otherEthnicity.value) {
        preferEthnicity.value = false;
      }
    }
  }

  ///Religion

  RxList<String> selectedReligions = <String>[].obs;
  RxBool showAllReligions = false.obs;
  RxBool preferReligion = false.obs;
  RxBool otherReligion = false.obs;

  void addOrRemoveReligion(String ethnicity) {
    if (selectedReligions.contains(ethnicity)) {
      selectedReligions.remove(ethnicity);
    } else if (selectedReligions.length < 5) {
      selectedReligions.add(ethnicity);
      preferReligion.value = false;
      // otherReligion.value = false;
    }
  }

  bool isReligionSelected(String ethnicity) {
    return selectedReligions.contains(ethnicity);
  }

  void religionPreferance() {
    preferReligion.value = !preferReligion.value;
    if (preferReligion.value) {
      selectedReligions.clear();
      // selectedReligion.value = '';
      if (showAllReligions.value) {
        showAllReligions.value = false;
      }
    }
  }

  void selectOtherReligion() {
    otherReligion.value = !otherReligion.value;
    if (otherReligion.value) {
      // selectedReligion.value = '';
      if (preferReligion.value && otherReligion.value) {
        preferReligion.value = false;
      }
    }
  }

  ImagePicker picker = ImagePicker();
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;
  bool _isImagePickerActive = false;

  Future<void> pickMultipleImages() async {
    // Check if image picker is already active
    if (_isImagePickerActive) {
      print("Image picker is already active.");
      return; // Exit if already picking images
    }
    try {
      _isImagePickerActive = true; // Set the flag to true
      // Count how many images have already been selected (i.e., are not null)
      int selectedImagesCount =
          imageList.where((element) => element.value != null).length;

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

  /// Education

  RxList<String> selectedEducations = <String>[].obs;
  RxBool preference = false.obs;

  void addOrRemoveEducation(String education) {
    if (selectedEducations.contains(education)) {
      selectedEducations.remove(education);
    } else if (selectedEducations.length < 3) {
      selectedEducations.add(education);
      preference.value = false;
    }
  }

  bool isEducationSelected(String education) {
    return selectedEducations.contains(education);
  }

  void changePreferance() {
    preference.value = !preference.value;
    if (preference.value) {
      selectedEducations.clear();
    }
  }

  /// kids
  RxList<String> selectedKidsOpt = <String>[].obs;
  RxBool kidsPreference = false.obs;

  void addOrRemoveKids(String kidsOption) {
    if (selectedKidsOpt.contains(kidsOption)) {
      selectedKidsOpt.remove(kidsOption);
    } else if (selectedKidsOpt.length < 3) {
      selectedKidsOpt.add(kidsOption);
      kidsPreference.value = false;
    }
  }

  void changeKidsPreference() {
    kidsPreference.value = !kidsPreference.value;
    if (kidsPreference.value) {
      selectedKidsOpt.clear();
    }
  }

  bool isKidSelected(String kidsOption) {
    return selectedKidsOpt.contains(kidsOption);
  }
}
