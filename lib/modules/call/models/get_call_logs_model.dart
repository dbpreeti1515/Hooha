class GetCallLogsModel {
  bool? status;
  String? message;
  List<CallLogData>? data;

  GetCallLogsModel({this.status, this.message, this.data});

  GetCallLogsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CallLogData>[];
      json['data'].forEach((v) {
        data!.add(CallLogData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CallLogData {
  String? id;
  String? userId;
  String? status;
  String? callStartTime;
  String? name;
  String? image;

  CallLogData(
      {this.id,
      this.userId,
      this.status,
      this.callStartTime,
      this.name,
      this.image});

  CallLogData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    status = json['status'];
    callStartTime = json['callStartTime'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    data['status'] = status;
    data['callStartTime'] = callStartTime;
    data['name'] = name;
    data['image'] = image;
    return data;
  }
}
