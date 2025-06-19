import 'package:get/get.dart';

class EducationLevelController extends GetxController {
  var selectedEducationLevel = ''.obs;

  void setSelectedLevel(String level) {
    if (selectedEducationLevel.value == level) {
      selectedEducationLevel.value = ''; // Deselect the item if it's already selected
    } else {
      selectedEducationLevel.value = level; // Select the new item
    }
  }
}


