import 'package:get/get.dart';
import '../model/user_details_model.dart';
import '../model/user_model.dart';
import '../repo/user_details_repo.dart';

class UserDetailController extends GetxController {
  static final _repo = Get.find<UserDtailsRepository>();
  var isLoading = false.obs;
  var userModel = Rxn<UserDetailsModelModel>();

  Future<void> getUserDetails(String userId) async {
    try {
      isLoading.value = true;
      final res = await _repo.getUserDetail(userId);
      userModel.value =
          res['data'] != null ? UserDetailsModelModel.fromJson(res) : null;
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
