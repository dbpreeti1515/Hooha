class LikedByModel {
  LikedByModel({
      bool? status, 
      String? message, 
      List<LikedByData>? data,}){
    _status = status;
    _message = message;
    _data = data;
}

  LikedByModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(LikedByData.fromJson(v));
      });
    }
  }
  bool? _status;
  String? _message;
  List<LikedByData>? _data;
LikedByModel copyWith({  bool? status,
  String? message,
  List<LikedByData>? data,
}) => LikedByModel(  status: status ?? _status,
  message: message ?? _message,
  data: data ?? _data,
);
  bool? get status => _status;
  String? get message => _message;
  List<LikedByData>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}


class LikedByData {
  LikedByData({
      String? id,
      String? name,
      String? profilePicture,
      String? age,}){
    _id = id;
    _name = name;
    _profilePicture = profilePicture;
    _age = age;
}

  LikedByData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _profilePicture = json['profilePicture'];
    _age = json['age'];
  }
  String? _id;
  String? _name;
  String? _profilePicture;
  String? _age;
  LikedByData copyWith({  String? id,
  String? name,
  String? profilePicture,
  String? age,
}) => LikedByData(  id: id ?? _id,
  name: name ?? _name,
  profilePicture: profilePicture ?? _profilePicture,
  age: age ?? _age,
);
  String? get id => _id;
  String? get name => _name;
  String? get profilePicture => _profilePicture;
  String? get age => _age;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['profilePicture'] = _profilePicture;
    map['age'] = _age;
    return map;
  }

}