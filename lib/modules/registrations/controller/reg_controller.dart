import 'dart:developer';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/registrations/auth/registration_repo.dart';
import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
import 'package:hooha/utils/constants/enum.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../../../data/datasources/remote/network_api_service.dart';
import '../../../routes/app_pages.dart';

class RegController extends GetxController {
  final regRepo = RegistrationRepo();

  /// profile screen variables
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var selectedNationality = "Select".obs;
  var isMale = false.obs;
  var isFemale = false.obs;
  var isOthers = false.obs;
  var selectedMonth = "Jan".obs;
  var selectedDate = "01".obs;
  var selectedYear = "1990".obs;

  List<String> nationality = [
    "Singapore",
    "Malaysia",
    "Thailand",
    "Indonesia",
    "China",
    "India",
    "Japan",
    "South Korea",
    "United States",
    "United Kingdom"
  ];

  /// bio_education_job_screen variables
  var selectedEducationLevel = ''.obs;
  TextEditingController bioController = TextEditingController();
  TextEditingController jobController = TextEditingController();

  // Bio and Job Validation Text Controllers
  var bio = "".obs;
  var job = "".obs;

  List<String> educationLevels = [
    "College/High School",
    "Bachelors",
    "Masters",
    "Ph.D.",
    "Others"
  ];

  /// Looking for partner job screen variables
  var maleSelected = false.obs;
  var femaleSelected = false.obs;
  var othersSelected = false.obs;

  // Controllers for min and max age
  TextEditingController minController = TextEditingController(text: "18");
  TextEditingController maxController = TextEditingController(text: "99");
  Rx<RangeValues> rangeValues = Rx<RangeValues>(RangeValues(18, 99));

  ///UPLOAD PHOTO SCREEN VARIABLES
  RxList<File> imageList = <File>[].obs;

  /// Hobbies screen variables
  var selectedHobbies = <String>[].obs;

  /// profile screen methods
  void updateGender(String gender) {
    if (gender == 'Male') {
      isMale.value = true;
      isFemale.value = false;
      isOthers.value = false;
    } else if (gender == 'Female') {
      isMale.value = false;
      isFemale.value = true;
      isOthers.value = false;
    } else {
      isMale.value = false;
      isFemale.value = false;
      isOthers.value = true;
    }
  }

  // Function to check if all fields are filled and then navigate to another screen
  void checkProfileAndNavigate(BuildContext context) {
    if (firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty &&
        (isMale.value || isFemale.value || isOthers.value) &&
        selectedNationality.value != "Select") {
      // All conditions met, navigate to the next screen
      context.push(AppRoutes.BIO_ED_JOB_SCREEN);
    } else {
      // Show an error message if any of the fields are empty
      AppSnackBar.showSnackbar(
          context: context,
          title: "Please fill all the fields.",
          type: SnackbarType.error);
    }
  }

  /// bio_education_job_screen methods
  void setSelectedLevel(String level) {
    if (selectedEducationLevel.value == level) {
      selectedEducationLevel.value =
          ''; // Deselect the item if it's already selected
    } else {
      selectedEducationLevel.value = level; // Select the new item
    }
  }

  // Check if all fields are valid and navigate
  void checkBioJobEdAndNavigate(BuildContext context) {
    log("************************** logicsss ${bioController.text.isNotEmpty && jobController.text.isNotEmpty && selectedEducationLevel.isNotEmpty}");
    if (bioController.text.isNotEmpty &&
        jobController.text.isNotEmpty &&
        selectedEducationLevel.isNotEmpty) {
      context.push(AppRoutes
          .LOOKING_FOR_PARTNER); // Replace '/nextScreen' with your desired route
    } else {
      AppSnackBar.showSnackbar(
          context: context,
          title: "Please fill all the fields",
          type: SnackbarType.error);
    }
  }

  ///looking for partner job screen methods

  // This method toggles selection and ensures only one option is selected at a time
  void selectGender(String gender) {
    if (gender == 'Male') {
      maleSelected.value = !maleSelected.value;
    } else if (gender == 'Female') {
      femaleSelected.value = !femaleSelected.value;
    } else {
      othersSelected.value = !othersSelected.value;
    }
  }

  void toggleHobby(String hobby) {
    if (selectedHobbies.contains(hobby)) {
      selectedHobbies.remove(hobby); // Deselect the item if already selected
    } else {
      selectedHobbies.add(hobby); // Add the hobby to the selected list
    }
  }

  // Check if all fields are valid and navigate
  void checkPartenerPrefAndNavigate(BuildContext context) {
    log("************************** male ${(maleSelected.value)}");
    log("************************** female ${(femaleSelected.value || othersSelected.value)}");
    log("************************** other ${(othersSelected.value)}");
    if ((maleSelected.value || femaleSelected.value || othersSelected.value)) {
      context.push(AppRoutes
          .UPLOAD_PHOTOS_SCREEN); // Replace '/nextScreen' with your desired route
    } else {
      AppSnackBar.showSnackbar(
          context: context,
          title: "Please select atleast one gender",
          type: SnackbarType.error);
    }
  }

  /// =============================
  /// Final API Call After 5th Screen
  /// =============================
  Future<void> submitProfile(BuildContext context) async {
    context.loaderOverlay.show();
    try {
      log("Function in try");
      // Gender string
      String gender = isMale.value
          ? "Male"
          : isFemale.value
              ? "Female"
              : "Others";

      // Partner looking for list
      List<String> partnerLookingFor = [];
      if (maleSelected.value) partnerLookingFor.add("Male");
      if (femaleSelected.value) partnerLookingFor.add("Female");
      if (othersSelected.value) partnerLookingFor.add("Others");

      // Validate required fields
      if (selectedHobbies.isEmpty)
      // (firstNameController.text.isEmpty ||
      //     lastNameController.text.isEmpty ||
      //     selectedNationality.value.isEmpty ||
      //     bioController.text.isEmpty ||
      //     selectedEducationLevel.value.isEmpty ||
      //     jobController.text.isEmpty ||
      //     partnerLookingFor.isEmpty ||
      //     selectedHobbies.isEmpty ||
      //     imageList.where((img) => img.value != null).isEmpty)

      {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Please select at least one hobby",
          type: SnackbarType.error,
        );
        context.loaderOverlay.hide();
        return;
      }

      // Prepare request body
      final body = <String, String>{
        'firstName': firstNameController.text,
        'lastName': lastNameController.text,
        'gender': gender,
        'nationality': selectedNationality.value,
        'bio': bioController.text,
        'educationLevel': selectedEducationLevel.value,
        'job': jobController.text,
        'partnerGender': partnerLookingFor.join(","),
        'partnerAgeRange[min]': rangeValues.value.start.toInt().toString(),
        'partnerAgeRange[max]': rangeValues.value.end.toInt().toString(),
      };

      // final body = <String, String>{
      //   'firstName': 'profile one',
      //   'lastName': 'Bazzar',
      //   'gender': 'Female',
      //   'nationality': 'Indian',
      //   'bio': 'I love coding',
      //   'educationLevel': 'Bachelors',
      //   'job': 'Software Developer',
      //   'partnerGender': 'Male',
      //   'partnerAgeRange[min]': '25',
      //   'partnerAgeRange[max]': '30',
      //   'hobbies[0]': 'Reading',
      //   'hobbies[1]': 'Music'
      // };


      for (int i = 0; i < selectedHobbies.length; i++) {
        body['hobbies[$i]'] = selectedHobbies[i];
      }

      // Add images as multiple files
      List<Map<String, String>> files = imageList.map((file) => {'images': file.path}).toList();


      // log("######### Images List: ");
      // for (int i = 0; i < imageList.length; i++) {
      //   log("images[$i] : ${imageList[i].path}");
      // }


      // for (int i = 0; i < imageList.length; i++) {
      //   ['images[$i]'] = imageList[i].path;
      // }


      // final files = <String, List<XFile>>{
      //   'images': imageList
      //       .where((img) => img.value != null)
      //       .map((img) => img.value!)
      //       .toList()
      // };

      log("---- The Data user entered till now"
          " \n firstName : ${firstNameController.text}"
          " \n lastName : ${lastNameController.text}"
          " \n gender: $gender,"
          " \n nationality: ${selectedNationality.value}"
          " \n bio: ${bioController.text}"
          " \n educationLevel : ${selectedEducationLevel.value}"
          " \n job : ${jobController.text} "
          " \n partnerGender : ${partnerLookingFor.join(", ")}"
          " \n partnerAgeRangeMIN : ${rangeValues.value.start.toInt().toString()}"
          " \n partnerAgeRangeMAX : ${rangeValues.value.end.toInt().toString()}"
          " \n hobbies : ${selectedHobbies.join(", ")}"
          " \n images count : ${imageList.map((file) => {
                file.path
              }).toList()}");

      log("body--------------->>>> ${body.toString()}");

      // Call API
      final response = await regRepo.createProfile(
          body: body, files: files );

      log("----response : $response");

      if (response['status'] == true) {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Profile created successfully!",
          type: SnackbarType.success,
        );
        // context.push(AppRoutes.SUBSCRIPTION_SCREEN);
        context.push(AppRoutes.DASHBOARD_VIEW);
      } else {
        AppSnackBar.showSnackbar(
          context: context,
          title: response['message'] ?? "Something went wrong",
          type: SnackbarType.error,
        );
      }
    } catch (e, st) {
      log("Error creating profile: $e");
      log(st.toString());
      AppSnackBar.showSnackbar(
        context: context,
        title: "Failed to create profile",
        type: SnackbarType.error,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
