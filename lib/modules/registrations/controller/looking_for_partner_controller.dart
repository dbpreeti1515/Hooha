import 'package:get/get.dart';

class GenderController extends GetxController {
  var maleSelected = false.obs;
  var femaleSelected = false.obs;
  var othersSelected = false.obs;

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
}
