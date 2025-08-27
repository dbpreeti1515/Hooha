class MatchedUserModel {
  MatchedUserModel({
    List<UserInfoModel>? matches,
    List<UserInfoModel>? chats,
  }) {
    _matches = matches;
    _chats = chats;
  }

  MatchedUserModel.fromJson(dynamic json) {
    if (json['matches'] != null) {
      _matches = [];
      json['matches'].forEach((v) {
        _matches?.add(UserInfoModel.fromJson(v));
      });
    }
    if (json['chats'] != null) {
      _chats = [];
      json['chats'].forEach((v) {
        _chats?.add(UserInfoModel.fromJson(v));
      });
    }
  }
  List<UserInfoModel>? _matches;
  List<UserInfoModel>? _chats;
  MatchedUserModel copyWith({
    List<UserInfoModel>? matches,
    List<UserInfoModel>? chats,
  }) =>
      MatchedUserModel(
        matches: matches ?? _matches,
        chats: chats ?? _chats,
      );
  List<UserInfoModel>? get matches => _matches;
  List<UserInfoModel>? get chats => _chats;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_matches != null) {
      map['matches'] = _matches?.map((v) => v.toJson()).toList();
    }
    if (_chats != null) {
      map['chats'] = _chats?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class UserInfoModel {
  UserInfoModel({
    String? id,
    String? name,
    String? image,
  }) {
    _id = id;
    _name = name;
    _image = image;
  }

  UserInfoModel.fromJson(dynamic json) {
    _id = json['_id'];
    _name = json['name'];
    _image = json['image'];
  }
  String? _id;
  String? _name;
  String? _image;
  UserInfoModel copyWith({
    String? id,
    String? name,
    String? image,
  }) =>
      UserInfoModel(
        id: id ?? _id,
        name: name ?? _name,
        image: image ?? _image,
      );
  String? get id => _id;
  String? get name => _name;
  String? get image => _image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['name'] = _name;
    map['image'] = _image;
    return map;
  }
}
