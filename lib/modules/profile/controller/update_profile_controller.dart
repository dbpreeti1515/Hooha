import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/home/model/user_model.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart';
import 'package:hooha/services/gemini_services.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../home/controller/home_controller.dart';

class UpdateProfileController extends GetxController {
  //------------------------------- for loading a data find controller -----------------
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();
  final HomeController homeController = Get.put(HomeController());

// -----------------------------TextFields controller ---------------------------
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController jobController = TextEditingController();
  TextEditingController minController = TextEditingController();
  TextEditingController maxController = TextEditingController();
  final Rx<RangeValues> rangeValues =
      Rx<RangeValues>(const RangeValues(18, 100));

  List<String> educationLevels = [
    "College/High School",
    "Bachelors",
    "Masters",
    "Ph.D.",
    "Others"
  ];

// ------------------------------- Variables ----------------------
  var selectedHobbies = <String>[].obs;
  var selectedGenders = <String>[].obs;
  var selectedPartnerNationality = <String>[].obs;
  var selectedEducationLevel = ''.obs;
  var maleSelected = false.obs;
  var femaleSelected = false.obs;
  var othersSelected = false.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
    ever(currentUserController.userModel, (user) {
      if (user != null && user.data != null) {
        firstNameController.text = user.data!.firstname ?? "";
        lastNameController.text = user.data!.lastname ?? "";
        emailController.text = user.data!.email ?? "";
        bioController.text = user.data!.bio ?? "";
        jobController.text = user.data!.job ?? "";
        selectedEducationLevel.value = user.data!.educationLevel ?? "";
        selectedHobbies.value = user.data!.hobbies ?? [];
        selectedGenders.value = user.data!.partnerPreferences!.gender ?? [];
        selectedPartnerNationality.value =
            user.data!.partnerPreferences!.countries ?? [];
        final min = user.data!.partnerPreferences!.ageRange!.min ?? 18;
        final max = user.data!.partnerPreferences!.ageRange!.max ?? 100;

        // keep controllers
        minController.text = min.toString();
        maxController.text = max.toString();

        // 🔹 update rangeValues too
        rangeValues.value = RangeValues(min.toDouble(), max.toDouble());
      }
    });
  }

  // ------------------------Helper Functions ----------------------

  void _loadUserData() {
    final currentUser = currentUserController.userModel.value;
    if (currentUser != null && currentUser.data != null) {
      firstNameController.text = currentUser.data!.firstname ?? "";
      lastNameController.text = currentUser.data!.lastname ?? "";
      emailController.text = currentUser.data!.email ?? "";
      bioController.text = currentUser.data!.bio ?? "";
      jobController.text = currentUser.data!.job ?? "";
      selectedEducationLevel.value = currentUser.data!.educationLevel ?? "";
      selectedHobbies.value = currentUser.data!.hobbies ?? [];
      selectedGenders.value =
          currentUser.data!.partnerPreferences!.gender ?? [];
      selectedPartnerNationality.value =
          currentUser.data!.partnerPreferences!.countries ?? [];
      final min = currentUser.data!.partnerPreferences!.ageRange!.min ?? 18;
      final max = currentUser.data!.partnerPreferences!.ageRange!.max ?? 100;

      minController.text = min.toString();
      maxController.text = max.toString();
      rangeValues.value = RangeValues(min.toDouble(), max.toDouble());
    }
  }

  void setSelectedLevel(String level) {
    if (selectedEducationLevel.value == level) {
      selectedEducationLevel.value = '';
    } else {
      selectedEducationLevel.value = level;
    }
  }

  /// Toggle gender selection (multi-select)
  void selectGender(String gender) {
    if (selectedGenders.contains(gender)) {
      selectedGenders.remove(gender);
    } else {
      selectedGenders.add(gender);
    }
  }

  void toggleHobby(String hobby) {
    if (selectedHobbies.contains(hobby)) {
      selectedHobbies.remove(hobby); // Deselect the item if already selected
    } else {
      selectedHobbies.add(hobby); // Add the hobby to the selected list
    }
  }

  /// Reset selectedHobbies to show only saved hobbies from API
  void resetToSavedHobbies() {
    final currentUser = currentUserController.userModel.value;
    if (currentUser != null && currentUser.data != null) {
      selectedHobbies.value =
          List<String>.from(currentUser.data!.hobbies ?? []);
    } else {
      selectedHobbies.clear();
    }
  }

  /// Reset gender preferences to show only saved values from API
  void resetToSavedGenderPreferences() {
    final currentUser = currentUserController.userModel.value;
    if (currentUser != null && currentUser.data != null) {
      selectedGenders.value =
          List<String>.from(currentUser.data!.partnerPreferences!.gender ?? []);
      selectedPartnerNationality.value = List<String>.from(
          currentUser.data!.partnerPreferences!.countries ?? []);

      final min = currentUser.data!.partnerPreferences!.ageRange!.min ?? 18;
      final max = currentUser.data!.partnerPreferences!.ageRange!.max ?? 100;
      minController.text = min.toString();
      maxController.text = max.toString();
      rangeValues.value = RangeValues(min.toDouble(), max.toDouble());
    } else {
      selectedGenders.clear();
      selectedPartnerNationality.clear();
      minController.text = "18";
      maxController.text = "100";
      rangeValues.value = const RangeValues(18, 100);
    }
  }

  // -----------------------Dependency injection-----------------------
  final ProfileRepo profileRepo = ProfileRepo();
  final GeminiService _geminiService = GeminiService();

// ----------------------------Api Functions ---------------------------

//********Update Personal Details */
  Future<void> updatePersonalDetail(BuildContext context) async {
    try {
      // show loader
      context.loaderOverlay.show();

      final body = {
        "firstName": firstNameController.text,
        "lastName": lastNameController.text
      };
      final response = await profileRepo.updateUserName(body);

      if (response['status'] == true) {
        currentUserController.userModel.update((user) {
          if (user != null) {
            user.data?.firstname = firstNameController.text;
            user.data?.lastname = lastNameController.text;
          }
        });

        await currentUserController.getCurrentUser();

        if (context.mounted) {
          context.pop();
          Fluttertoast.showToast(msg: response['message']);
        }

        print('personal details updated successfully: ${response['message']}');
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(msg: response['message'] ?? "Update failed");
        }
      }
    } catch (e) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: "Error: $e");
      }
    } finally {
      // ✅ always hide loader last
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

//********Update Bio */
  Future<void> updateBioDetail(BuildContext context) async {
    try {
      // show loader
      context.loaderOverlay.show();

      final body = {"bio": bioController.text};
      final response = await profileRepo.updateUserBio(body);

      if (response['status'] == true) {
        currentUserController.userModel.update((user) {
          if (user != null) {
            user.data?.bio = bioController.text;
          }
        });

        await currentUserController.getCurrentUser();

        if (context.mounted) {
          context.pop();
          Fluttertoast.showToast(msg: response['message']);
        }

        print('profile bio updated successfully: ${response['message']}');
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(msg: response['message'] ?? "Update failed");
        }
      }
    } catch (e) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: "Error: $e");
      }
    } finally {
      // ✅ always hide loader last
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

//********Update Job */
  Future<void> updateJobDetail(BuildContext context) async {
    try {
      // show loader
      context.loaderOverlay.show();

      final body = {"job": jobController.text};
      final response = await profileRepo.updateUserJob(body);

      if (response['status'] == true) {
        currentUserController.userModel.update((user) {
          if (user != null) {
            user.data?.job = jobController.text;
          }
        });

        await currentUserController.getCurrentUser();

        if (context.mounted) {
          context.pop();
          Fluttertoast.showToast(msg: response['message']);
        }

        print('profile job updated successfully: ${response['message']}');
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(msg: response['message'] ?? "Update failed");
        }
      }
    } catch (e) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: "Error: $e");
      }
    } finally {
      // ✅ always hide loader last
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

//********Update Educaion */
  Future<void> updateEducationDetail(BuildContext context) async {
    try {
      // show loader
      context.loaderOverlay.show();

      final body = {"educationLevel": selectedEducationLevel.value};
      final response = await profileRepo.updateUserEducation(body);

      if (response['status'] == true) {
        currentUserController.userModel.update((user) {
          if (user != null) {
            user.data?.educationLevel = selectedEducationLevel.value;
          }
        });

        await currentUserController.getCurrentUser();

        if (context.mounted) {
          context.pop();
          Fluttertoast.showToast(msg: response['message']);
        }

        print('Education updated successfully: ${response['message']}');
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(msg: response['message'] ?? "Update failed");
        }
      }
    } catch (e) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: "Error: $e");
      }
    } finally {
      // ✅ always hide loader last
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

//********Update Hobbies */
  Future<void> updateUserHobbies(BuildContext context) async {
    try {
      // show loader
      context.loaderOverlay.show();

      final body = {"hobbies": selectedHobbies};
      final response = await profileRepo.updateHobbies(body);

      if (response['status'] == true) {
        // Update local user data with new hobbies
        currentUserController.userModel.update((user) {
          if (user != null) {
            user.data?.hobbies = List<String>.from(selectedHobbies);
          }
        });

        // Refresh user data from API
        await currentUserController.getCurrentUser();

        if (context.mounted) {
          context.pop();
          Fluttertoast.showToast(msg: response['message']);
        }

        print('Hobbies updated successfully: ${response['message']}');
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(msg: response['message'] ?? "Update failed");
        }
      }
    } catch (e) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: "Error: $e");
      }
    } finally {
      // ✅ always hide loader last
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

//********Update Preferences  */
  Future<void> updateUserPreference(BuildContext context) async {
    try {
      // show loader
      context.loaderOverlay.show();

      final body = {
        "ageRange": {"min": minController.text, "max": maxController.text},
        "gender": selectedGenders,
        "countries": selectedPartnerNationality
      };
      final response = await profileRepo.updateUserPreferences(body);

      if (response['status'] == true) {
        // Update local user data immediately
        currentUserController.userModel.update((user) {
          if (user != null) {
            // Create new PartnerPreferences object with updated values
            user.data?.partnerPreferences = PartnerPreferences(
              ageRange: AgeRange(
                min: int.tryParse(minController.text) ?? 18,
                max: int.tryParse(maxController.text) ?? 100,
              ),
              gender: List<String>.from(selectedGenders),
              countries: List<String>.from(selectedPartnerNationality),
            );
          }
        });

        // Refresh user data from API
        await currentUserController.getCurrentUser();
        
        // Add a small delay to ensure user model is updated
        await Future.delayed(const Duration(milliseconds: 500));
        
        // Refresh matched profiles with updated preferences
        await homeController.fetchMatchedProfiles();
        
        if (context.mounted) {
          context.pop();
          Fluttertoast.showToast(msg: response['message']);
        }

        print('Preferences updated successfully: ${response['message']}');
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(msg: response['message'] ?? "Update failed");
        }
      }
    } catch (e) {
      if (context.mounted) {
        Fluttertoast.showToast(msg: "Error: $e");
      }
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // for generate a bio
  Future<void> generateBio() async {
    try {
      final currentUser = currentUserController.userModel.value;
      isLoading.value = true;
      // Predefined prompt
      final prompt = """
                    Write a short and engaging self bio (first-person style, like I'm introducing myself). 
                    Use these details: 
                    - Name: ${currentUser?.data!.firstname ?? firstNameController.text} ${currentUser?.data!.lastname ?? ""}
                    - Zodiac sign: ${currentUser?.data!.zodiacSign}
                    - Gender: ${currentUser?.data!.gender}
                    Keep it friendly, authentic, and positive. 
                    Length: max 250 characters. 
                    Avoid using 'He', 'She', 'His', 'Her' — write as if I'm speaking about myself.""";

      final result = await _geminiService.askGemini(prompt);

      bioController.text = result;
    } catch (e) {
      bioController.text = "⚠️ Failed to generate bio";
    } finally {
      isLoading.value = false;
    }
  }
}
