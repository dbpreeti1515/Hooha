import 'package:get/get.dart';
import 'package:hooha/modules/liked_by/model/liked_by_model.dart';
import 'package:hooha/modules/liked_by/repository/liked_by_repository.dart';

class LikedByController extends GetxController {
  RxBool isLoading = false.obs;

  final LikedByRepository _repository = LikedByRepository();

  // Reactive user object
  var likedByUsers = Rxn<LikedByModel>();

  @override
  void onInit() {
    super.onInit();
    getLikedByUsers();
  }

  // Fetch current user profile
  Future<void> getLikedByUsers() async {
    try {
      isLoading.value = true;
      final response = await _repository.getLikedByUser();

      if (response['data'] != null) {
        likedByUsers.value = LikedByModel.fromJson(response);
      } else {
        throw Exception('Failed to load user data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
