class NotificationModel {
  final bool? status;
  final String? message;
  final List<NotificationData>? data;

  NotificationModel({
    this.status,
    this.message,
    this.data,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? List<NotificationData>.from(
              (json['data'] as List).map((x) => NotificationData.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.map((x) => x.toJson()).toList(),
      };
}

class NotificationData {
  final String? id;
  final String? title;
  final String? message;
  final String? createdAt;

  NotificationData({
    this.id,
    this.title,
    this.message,
    this.createdAt,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      id: json['_id'] as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      createdAt: json['createdAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'title': title,
        'message': message,
        'createdAt': createdAt,
      };

  static NotificationData empty() => NotificationData();
}
