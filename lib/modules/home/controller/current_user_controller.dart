import 'package:get/get.dart';
import 'package:hooha/modules/home/repo/user_repository.dart';

import '../model/user_model.dart';

class CurrentUserController extends GetxController {
  static CurrentUserController get instance => Get.find();
  RxBool isLoading = false.obs;

  final UserRepository _userRepository = UserRepository();

  // Reactive user object
  var userModel = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    getCurrentUser();
  }

  // Fetch current user profile
  Future<void> getCurrentUser() async {
    try {
      isLoading.value = true;
      final response = await _userRepository.getUser();
      if (response['data'] != null) {
        userModel.value = UserModel.fromJson(response['data']);
      } else {
        throw Exception('Failed to load user data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }
}
