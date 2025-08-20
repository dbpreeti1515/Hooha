class PrivacyPolicyModel {
  bool? success;
  String? message;
  List<PrivacyPolicyData>? data;

  PrivacyPolicyModel({this.success, this.message, this.data});

  PrivacyPolicyModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PrivacyPolicyData>[];
      json['data'].forEach((v) {
        data!.add(PrivacyPolicyData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PrivacyPolicyData {
  String? title;
  String? description;
  String? createdAt;

  PrivacyPolicyData({this.title, this.description, this.createdAt});

  PrivacyPolicyData.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['description'] = description;
    data['createdAt'] = createdAt;
    return data;
  }
}
