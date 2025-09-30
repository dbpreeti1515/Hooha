import 'package:get/get.dart';
import 'package:hooha/modules/notification/model/notification_model.dart';
import 'package:hooha/modules/notification/repository/notification_repo.dart';

class NotificationController extends GetxController {
  // -------------------------Variables ----------------------
  final isLoading = false.obs;
  final notificationList = <NotificationData>[].obs;

  // -------------------------Functions ----------------------
  @override
  void onInit() {
    // getNotification();
    super.onInit();
  }

  // -------------------------Dependency Injection ----------------------
  final NotificationRepo notificationRepo = NotificationRepo();
  Future<void> getNotification() async {
    try {
      isLoading.value = true;
      final response = await notificationRepo.getNotification();
      final value = NotificationModel.fromJson(response);
      print(response);
      if (value.status == true) {
        notificationList.value = value.data ?? [];
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
