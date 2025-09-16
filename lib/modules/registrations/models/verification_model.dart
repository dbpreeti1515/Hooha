class VerificationModel {
  bool? status;
  String? message;
  VerificationData? data;

  VerificationModel({this.status, this.message, this.data});

  VerificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ?  VerificationData.fromJson(json['data']) : null;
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

class VerificationData {
  String? id;
  bool? isVeriffVerified;
  String? veriffSessionId;

  VerificationData({this.id, this.isVeriffVerified, this.veriffSessionId});

  VerificationData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isVeriffVerified = json['isVeriffVerified'];
    veriffSessionId = json['veriffSessionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['isVeriffVerified'] = isVeriffVerified;
    data['veriffSessionId'] = veriffSessionId;
    return data;
  }
}
