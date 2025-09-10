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
    final Map<String, dynamic> result = <String, dynamic>{};
    result['status'] = status;
    result['message'] = message;
    if (data != null) {
      result['data'] = data!.map((v) => v.toJson()).toList();
    }
    return result;
  }
}

class CallLogData {
  String? id;
  String? userId;
  String? receiverId; // ✅ added
  String? status;
  String? callStartTime;
  String? name;
  String? image;
  String? userRole; // ✅ added

  CallLogData({
    this.id,
    this.userId,
    this.receiverId,
    this.status,
    this.callStartTime,
    this.name,
    this.image,
    this.userRole,
  });

  CallLogData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    receiverId = json['receiverId'];
    status = json['status'];
    callStartTime = json['callStartTime'];
    name = json['name'];
    image = json['image'];
    userRole = json['userRole'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['id'] = id;
    result['userId'] = userId;
    result['receiverId'] = receiverId;
    result['status'] = status;
    result['callStartTime'] = callStartTime;
    result['name'] = name;
    result['image'] = image;
    result['userRole'] = userRole;
    return result;
  }
}
