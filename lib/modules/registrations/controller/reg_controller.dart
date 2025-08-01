import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/utils/components/snackbar/app_snackbar.dart';
import 'package:hooha/utils/constants/enum.dart';
import 'package:image_picker/image_picker.dart';

import '../../../routes/app_pages.dart';

class RegController extends GetxController {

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
  RxList<Rx<XFile?>> imageList = <Rx<XFile?>>[].obs;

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
      AppSnackBar.showSnackbar(context: context, title: "Please fill all the fields." , type: SnackbarType.error);
    }
  }


 /// bio_education_job_screen methods
  void setSelectedLevel(String level) {
    if (selectedEducationLevel.value == level) {
      selectedEducationLevel.value = ''; // Deselect the item if it's already selected
    } else {
      selectedEducationLevel.value = level; // Select the new item
    }
  }
  // Check if all fields are valid and navigate
  void checkBioJobEdAndNavigate(BuildContext context) {

    log("************************** logicsss ${bioController.text.isNotEmpty &&
        jobController.text.isNotEmpty
        && selectedEducationLevel.isNotEmpty}");
    if (bioController.text.isNotEmpty &&
        jobController.text.isNotEmpty
       && selectedEducationLevel.isNotEmpty
        ) {
      context.push(AppRoutes.LOOKING_FOR_PARTNER);  // Replace '/nextScreen' with your desired route
    } else {

     AppSnackBar.showSnackbar(context: context, title: "Please fill all the fields" , type: SnackbarType.error);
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
// Check if all fields are valid and navigate
  void checkPartenerPrefAndNavigate(BuildContext context) {

    log("************************** male ${(maleSelected.value)}");
    log("************************** female ${(femaleSelected.value || othersSelected.value)}");
    log("************************** other ${(othersSelected.value)}");
    if (
       (maleSelected.value || femaleSelected.value || othersSelected.value)
    ) {
      context.push(AppRoutes.UPLOAD_PHOTOS_SCREEN);  // Replace '/nextScreen' with your desired route
    } else {
      AppSnackBar.showSnackbar(context: context, title: "Please select atleast one gender" , type: SnackbarType.error);
    }
  }


}
