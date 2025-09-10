class StartCallModel {
  bool? status;
  String? message;
  StartCallData? data;

  StartCallModel({this.status, this.message, this.data});

  StartCallModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? StartCallData.fromJson(json['data']) : null;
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

class StartCallData {
  String? id;
  String? callType;
  String? callStartTime;
  String? callReceiverId;
  String? status;

  StartCallData(
      {this.id,
      this.callType,
      this.callStartTime,
      this.callReceiverId,
      this.status});

  StartCallData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    callType = json['callType'];
    callStartTime = json['callStartTime'];
    callReceiverId = json['callReceiverId'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['callType'] = callType;
    data['callStartTime'] = callStartTime;
    data['callReceiverId'] = callReceiverId;
    data['status'] = status;
    return data;
  }
}
