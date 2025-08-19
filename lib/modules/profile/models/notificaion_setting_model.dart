class NotificationSettingModel {
  bool? status;
  String? message;
  NotificationSettingData? data;

  NotificationSettingModel({this.status, this.message, this.data});

  NotificationSettingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null
        ? NotificationSettingData.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class NotificationSettingData {
  bool? allNotifications;
  bool? chatCallNotifications;

  NotificationSettingData({this.allNotifications, this.chatCallNotifications});

  NotificationSettingData.fromJson(Map<String, dynamic> json) {
    allNotifications = json['allNotifications'];
    chatCallNotifications = json['chatCallNotifications'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['allNotifications'] = allNotifications;
    data['chatCallNotifications'] = chatCallNotifications;
    return data;
  }
}
