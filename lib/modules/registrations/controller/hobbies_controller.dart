import 'package:get/get.dart';

class HobbiesController extends GetxController {
  var selectedHobbies = <String>[].obs; // List of selected hobbies

  // Method to toggle the selection of a hobby
  void toggleHobby(String hobby) {
    if (selectedHobbies.contains(hobby)) {
      selectedHobbies.remove(hobby); // Deselect the item if already selected
    } else {
      selectedHobbies.add(hobby); // Add the hobby to the selected list
    }
  }



}


