import 'package:get/get.dart';
import 'package:hooha/modules/profile/models/notificaion_setting_model.dart';
import 'package:hooha/modules/profile/repositories/profile_repo.dart';

class NotificationSettingController extends GetxController {
// ------------------- Variables --------------------------
  RxBool isLoading = false.obs;

  /// Whether all notifications are enabled
  final allNotifications = false.obs;

  /// Whether chat & call notifications are enabled
  final chatCallNotifications = false.obs;

  /// Toggle all notifications.
  /// If you turn ALL off, also turn off Chat & Call.
  void toggleAllNotifications(bool value) {
    allNotifications.value = value;
    if (!value) {
      chatCallNotifications.value = false;
    }
  }

  /// Toggle chat & call notifications (only if ALL is on)
  void toggleChatCallNotifications(bool value) {
    if (allNotifications.value) {
      chatCallNotifications.value = value;
    }
  }

// ----------------Dependency Injection------------------------------
  final ProfileRepo profileRepo = ProfileRepo();

// ----------------------------Api Functions---------------------------
  Future<void> getNotificationSetting() async {
    try {
      isLoading.value = true;
      final response = await profileRepo.getNotificationSetting();
      final value = NotificationSettingModel.fromJson(response);
      print(response);
      if (value.status == true) {
        allNotifications.value = value.data!.allNotifications ?? false;
        chatCallNotifications.value =
            value.data!.chatCallNotifications ?? false;
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateNotificationValue() async {
    try {
      isLoading.value = true;

      final body = {
        "allNotifications": allNotifications.value,
        "chatCallNotifications": chatCallNotifications.value
      };

      final response = await profileRepo.updateNotificationSetting(body);
      final value = NotificationSettingModel.fromJson(response);
      print(response);

      if (value.status == true) {
        allNotifications.value = value.data?.allNotifications ?? false;
        chatCallNotifications.value =
            value.data?.chatCallNotifications ?? false;
      }
    } catch (e) {
      print("⚠️ updateNotificationValue error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getNotificationSetting();
  }
}
