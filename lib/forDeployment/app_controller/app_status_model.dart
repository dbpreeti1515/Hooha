class AppStatusModel {
  bool? status;
  String? message;
  Data? data;

  AppStatusModel({this.status, this.message, this.data});

  AppStatusModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  bool? appStatus;

  Data({this.appStatus});

  Data.fromJson(Map<String, dynamic> json) {
    appStatus = json['appStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['appStatus'] = appStatus;
    return data;
  }
}
