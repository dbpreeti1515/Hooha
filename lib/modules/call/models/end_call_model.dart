class EndCallModel {
  bool? status;
  String? message;
  EndCallData? data;

  EndCallModel({this.status, this.message, this.data});

  EndCallModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? EndCallData.fromJson(json['data']) : null;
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

class EndCallData {
  String? id;
  String? callType;
  String? callReceiverId;
  String? callStartTime;
  String? callEndTime;
  String? duration;
  String? status;

  EndCallData(
      {this.id,
      this.callType,
      this.callReceiverId,
      this.callStartTime,
      this.callEndTime,
      this.duration,
      this.status});

  EndCallData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    callType = json['callType'];
    callReceiverId = json['callReceiverId'];
    callStartTime = json['callStartTime'];
    callEndTime = json['callEndTime'];
    duration = json['duration'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['callType'] = callType;
    data['callReceiverId'] = callReceiverId;
    data['callStartTime'] = callStartTime;
    data['callEndTime'] = callEndTime;
    data['duration'] = duration;
    data['status'] = status;
    return data;
  }
}
