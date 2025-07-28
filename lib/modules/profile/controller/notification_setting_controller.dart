// notification_setting_controller.dart

import 'package:get/get.dart';

class NotificationController extends GetxController {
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
}
