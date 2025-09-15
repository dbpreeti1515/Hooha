class FindFriendsModel {
  bool? status;
  String? message;
  List<FindFriendsData>? data;

  FindFriendsModel({this.status, this.message, this.data});

  FindFriendsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <FindFriendsData>[];
      json['data'].forEach((v) {
        data!.add( FindFriendsData.fromJson(v));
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

class FindFriendsData {
  String? id;
  String? name;
  String? age;
  String? profilePicture;

  FindFriendsData({this.id, this.name, this.age, this.profilePicture});

  FindFriendsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    age = json['age'];
    profilePicture = json['profilePicture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['age'] = age;
    data['profilePicture'] = profilePicture;
    return data;
  }
}
