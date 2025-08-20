class HoroScopeModel {
  bool? status;
  String? message;
  HoroScopeData? data;

  HoroScopeModel({this.status, this.message, this.data});

  HoroScopeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? HoroScopeData.fromJson(json['data']) : null;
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

class HoroScopeData {
  String? userId;
  String? name;
  String? description;
  String? image;

  HoroScopeData({this.userId, this.name, this.description, this.image});

  HoroScopeData.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['name'] = name;
    data['description'] = description;
    data['image'] = image;
    return data;
  }
}
