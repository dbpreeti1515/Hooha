class CreateSessionModel {
  bool? status;
  String? message;
  CreateSessionData? data;

  CreateSessionModel({this.status, this.message, this.data});

  CreateSessionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ?  CreateSessionData.fromJson(json['data']) : null;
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

class CreateSessionData {
  String? sessionId;
  String? sessionUrl;
  String? userId;

  CreateSessionData({this.sessionId, this.sessionUrl, this.userId});

  CreateSessionData.fromJson(Map<String, dynamic> json) {
    sessionId = json['sessionId'];
    sessionUrl = json['sessionUrl'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sessionId'] = sessionId;
    data['sessionUrl'] = sessionUrl;
    data['user_id'] = userId;
    return data;
  }
}
