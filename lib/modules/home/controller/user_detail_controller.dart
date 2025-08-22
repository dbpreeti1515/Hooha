import 'package:get/get.dart';
import '../model/UserDetailModel.dart';
import '../model/user_model.dart';
import '../repo/user_details_repo.dart';

class UserDetailController extends GetxController {
  static final _repo = Get.find<UserDtailsRepository>();
  var isLoading = false.obs;
  var userModel = Rxn<UserDetailModel>();

  Future<void> getUserDetails(String userId) async {
    try {
      isLoading.value = true;
      final res = await _repo.getUserDetail(userId);
      userModel.value =
          res['data'] != null ? UserDetailModel.fromJson(res) : null;
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
