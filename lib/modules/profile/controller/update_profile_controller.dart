import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart';
import 'package:loader_overlay/loader_overlay.dart';

class UpdateProfileController extends GetxController {
  //------------------------------- for loading a data find controller -----------------
  final CurrentUserController currentUserController =
      Get.find<CurrentUserController>();

// -----------------------------TextFields controller ---------------------------
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController jobController = TextEditingController();

  List<String> educationLevels = [
    "College/High School",
    "Bachelors",
    "Masters",
    "Ph.D.",
    "Others"
  ];

// ------------------------------- Variables ----------------------
  var selectedEducationLevel = ''.obs;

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
    }
  }

  void setSelectedLevel(String level) {
    if (selectedEducationLevel.value == level) {
      selectedEducationLevel.value = '';
    } else {
      selectedEducationLevel.value = level;
    }
  }

  // -----------------------Dependency injection-----------------------
  final ProfileRepo profileRepo = ProfileRepo();

// ----------------------------Api Functions ---------------------------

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
}
