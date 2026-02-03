import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/forDeployment/app_controller/app_status_controller.dart';
import 'package:hooha/modules/registrations/auth/registration_repo.dart';
import 'package:hooha/modules/registrations/controller/dob_controller.dart';
import 'package:hooha/services/gemini_services.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../../../data/datasources/local/user_prefrence.dart';
import '../../../routes/app_pages.dart';

class RegController extends GetxController {
  final AppStatusController appStatusController = Get.find();

  final DobController dobController = Get.put(DobController());
  final regRepo = RegistrationRepo();
  final GeminiService _geminiService = GeminiService();
  TextEditingController firstNameController = TextEditingController();

  TextEditingController lastNameController = TextEditingController();
  var selectedNationality = "Select".obs;
  var selectedPartnerNationality = <String>[].obs;
  var isMale = false.obs;
  var isFemale = false.obs;
  var isOthers = false.obs;
  var selectedMonth = "Jan".obs;
  var selectedDate = "01".obs;
  var selectedYear = "1990".obs;
  var isProfileCreated = false.obs;
  final isLoading = false.obs;

  // social login management
  var isSocialLogin = false.obs;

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
    final firstName = firstNameController.text.trim();
    final lastName = lastNameController.text.trim();

    log("first name : $firstName");
    log("last name : $lastName");
    log("gender : ${isMale.value}, ${isFemale.value}, ${isOthers.value}");
    log("nationality : ${selectedNationality.value}");
    log("************************** logicsss ${firstName.isNotEmpty && lastName.isNotEmpty && (isMale.value || isFemale.value || isOthers.value) && selectedNationality.value != "Select"}");

    if (isSocialLogin.value &&
        (isMale.value || isFemale.value || isOthers.value) &&
        selectedNationality.value != "Select") {
      context.push(AppRoutes.BIO_ED_JOB_SCREEN);
    } else if (firstName.isNotEmpty &&
        lastName.isNotEmpty &&
        (isMale.value || isFemale.value || isOthers.value) &&
        selectedNationality.value != "Select") {
      // All conditions met, navigate to the next screen
      context.push(AppRoutes.BIO_ED_JOB_SCREEN);
    } else {
      // Show an error message if any of the fields are empty
      Fluttertoast.showToast(msg: "Please fill all the fields.");
    }
  }

  void checkProfileAndNavigateOptional(BuildContext context) {
    final firstName = firstNameController.text.trim();
    // final lastName = lastNameController.text.trim();

    if (isSocialLogin.value &&
        !(isMale.value || isFemale.value || isOthers.value)) {
      Fluttertoast.showToast(msg: "Please select your gender.");
    } else if (isSocialLogin.value == false && firstName.isEmpty) {
      Fluttertoast.showToast(msg: "Please add First Name");
    } else if (isSocialLogin.value == false &&
        !(isMale.value || isFemale.value || isOthers.value)) {
      Fluttertoast.showToast(msg: "Please select your gender.");
    } else {
      context.push(AppRoutes.BIO_ED_JOB_SCREEN);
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
    final userBio = bioController.text.trim();
    final userJob = jobController.text.trim();
    log("************************** logicsss ${bioController.text.isNotEmpty && jobController.text.isNotEmpty && selectedEducationLevel.isNotEmpty}");
    if (userBio.isNotEmpty &&
        userJob.isNotEmpty &&
        selectedEducationLevel.isNotEmpty) {
      context.push(AppRoutes
          .LOOKING_FOR_PARTNER); // Replace '/nextScreen' with your desired route
    } else {
      Fluttertoast.showToast(msg: "Please fill all the fields");
    }
  }

  void checkBioJobEdAndNavigateOptional(BuildContext context) {
    final userBio = bioController.text.trim();
    // final userJob = jobController.text.trim();

    if (userBio.isEmpty) {
      Fluttertoast.showToast(msg: "Please add your bio.");
    } else {
      context.push(AppRoutes.LOOKING_FOR_PARTNER);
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
    log("male ${(maleSelected.value)} female ${(femaleSelected.value || othersSelected.value)} other ${(othersSelected.value)} partner nationality ${(selectedPartnerNationality)}");

    if (!(maleSelected.value || femaleSelected.value || othersSelected.value)) {
      Fluttertoast.showToast(
          msg: "Please select at least one Gender",);
      return;
    } else if (selectedPartnerNationality.isEmpty) {
      Fluttertoast.showToast( msg: "Please select at least one nationality",);
      return;
    } else {
      context.push(AppRoutes.UPLOAD_PHOTOS_SCREEN,
      extra: {
        "originBack": "lookingForPartner",
      });
    }
  }

  void checkPartenerPrefAndNavigateOptional(BuildContext context) {
    if (!(maleSelected.value || femaleSelected.value || othersSelected.value)) {
      Fluttertoast.showToast(msg: "Please select at least one gender");
    } else {
      context.push(AppRoutes.UPLOAD_PHOTOS_SCREEN,
      extra: {
        "originBack": "lookingForPartner",
      });
    }
  }

  // calculating the payload size for testing

  Future<void> _logPayloadSize(
    Map<String, String> body,
    List<Map<String, String>> files,
  ) async {
    // 🔹 1. Calculate JSON/text body size
    final bodyJson = jsonEncode(body);
    final bodyBytes = utf8.encode(bodyJson).length;

    // 🔹 2. Calculate total file size
    int totalFileBytes = 0;
    for (var fileMap in files) {
      final filePath = fileMap.values.first;
      final file = File(filePath);
      if (await file.exists()) {
        totalFileBytes += await file.length();
      }
    }

    // 🔹 3. Calculate total payload size
    final totalBytes = bodyBytes + totalFileBytes;
    final totalKB = totalBytes / 1024;
    final totalMB = totalKB / 1024;

    // 🔹 4. Log the results
    log("📦 Body size: ${(bodyBytes / 1024).toStringAsFixed(2)} KB");
    log("🖼️ Files size: ${(totalFileBytes / 1024).toStringAsFixed(2)} KB");
    log("🚀 Total payload size: ${totalMB.toStringAsFixed(2)} MB");
  }

  /// =============================
  /// Final API Call After 5th Screen
  /// =============================
  Future<void> submitProfile(BuildContext context) async {
    var appStatus = appStatusController.appStatus.value?.data?.appStatus;
    context.loaderOverlay.show();
    try {
      log("Function in try");
      final prefs = UserPreferences();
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

      // Prepare request body
      final body = <String, String>{
        'firstName': firstNameController.text.capitalize.toString(),
        'lastName': lastNameController.text.capitalize.toString(),
        'gender': gender,
        'nationality': appStatus == true ? "India" : selectedNationality.value,
        'bio': bioController.text,
        'educationLevel':
            appStatus == true ? "Bachelors" : selectedEducationLevel.value,
        'job': appStatus == true ? "Corporate Employee" : jobController.text,
        'partnerAgeRange[min]': rangeValues.value.start.toInt().toString(),
        'partnerAgeRange[max]': rangeValues.value.end.toInt().toString(),
      };

      for (int i = 0; i < partnerLookingFor.length; i++) {
        body['partnerGender[$i]'] = partnerLookingFor[i];
      }

      // for (int i = 0; i < selectedPartnerNationality.length; i++) {
      //   body['partnerCountries[$i]'] = selectedPartnerNationality[i];
      // }

      body['partnerCountries'] =
          appStatus == true ? "India" : jsonEncode(selectedPartnerNationality);

      print(
          "************************** partner nationality ${body['partnerCountries']}");

      for (int i = 0; i < selectedHobbies.length; i++) {
        body['hobbies[$i]'] = selectedHobbies[i];
      }

      // Add images as multiple files
      List<Map<String, String>> files = [];
      for (int i = 0; i < imageList.length; i++) {
        files.add({'images[$i]': imageList[i].path});
      }

      log("######### Images List: ");
      for (int i = 0; i < imageList.length; i++) {
        log("images[$i] : ${imageList[i].path}");
      }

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
          " \n partnerCountries : ${selectedPartnerNationality.join(", ")}"
          " \n hobbies : ${selectedHobbies.join(", ")}"
          " \n images count : ${imageList.map((file) => {
                file.path
              }).toList()}");

      log("body--------------->>>> ${body.toString()}");

      _logPayloadSize(body, files);

      // Call API
      final response = await regRepo.createProfile(body: body, files: files);

      log("----response : $response");

      if (response['status'] == true) {
        // setUser(newUser: User.fromJson(response['data'])); //  Set User Data
        // await prefs.setToken(response['data']['token']); // Save Token
        // await prefs.setUserId(response['data']['id']); //  Store User ID
        //await prefs.setIsLoggedIn(true);

        if (context.mounted) {
          Fluttertoast.showToast(msg: "Profile created successfully!");
        }

        await prefs.setIsLoggedIn(true);
        if (context.mounted) {
          context.go(AppRoutes.DASHBOARD_VIEW);
          isProfileCreated.value = true;
        }
      } else {
        Fluttertoast.showToast(msg: response['message']);
      }
    } catch (e, st) {
      log("Error creating profile: $e");
      log("***************************$st");
    } finally {
      context.loaderOverlay.hide();
    }
  }

// for generate a bio by AI
  Future<void> generateBio() async {
    try {
      isLoading.value = true;
      String gender = isMale.value
          ? "Male"
          : isFemale.value
              ? "Female"
              : "Others";
      // final prompt = "Generate a bio based on my details, "
      //     "name: ${"${firstNameController.text} ${lastNameController.text}"}, zodiac: ${dobController.zodiacSign},$gender in 250 characters max. Note : Do not write He, His, write like writting forself";
      final prompt = """
Write a short and engaging self bio (first-person style, like I'm introducing myself). 
Use these details: 
- Name: ${firstNameController.text} ${lastNameController.text} ,
- Zodiac sign: ${dobController.zodiacSign}
- Gender: $gender
Keep it friendly, authentic, and positive. 
Length: max 200 characters. 
Avoid using 'He', 'She', 'His', 'Her' — write as if I'm speaking about myself.
""";

      // Ask Gemini (only send user prompt, not chat history)
      final result = await _geminiService.askGemini(prompt);

      bioController.text = result;
    } catch (e) {
      bioController.text = "⚠️ Failed to generate bio";
    } finally {
      isLoading.value = false;
    }
  }
}
