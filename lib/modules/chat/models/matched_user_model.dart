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
  final String? id;
  final String? name;
  final String? image;
  final String? lastMessage;
  final String? time;
  final String? status;
  final String? readAt;
  final String? deliveredAt;
  final String? createdAt;
  final String? sentOrDeliveredCount;

  UserInfoModel({
    this.id,
    this.name,
    this.image,
    this.lastMessage,
    this.time,
    this.status,
    this.readAt,
    this.deliveredAt,
    this.createdAt,
    this.sentOrDeliveredCount,
  });

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      lastMessage: json['lastMessage'] as String?,
      time: json['time'] as String?,
      status: json['status'] as String?,
      readAt: json['readAt'] as String?,
      deliveredAt: json['deliveredAt'] as String?,
      createdAt: json['createdAt'] as String?,
      sentOrDeliveredCount: json['sentOrDeliveredCount']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'image': image,
      'lastMessage': lastMessage,
      'time': time,
      'status': status,
      'readAt': readAt,
      'deliveredAt': deliveredAt,
      'createdAt': createdAt,
      'sentOrDeliveredCount': sentOrDeliveredCount,
    };
  }

  UserInfoModel copyWith({
    String? id,
    String? name,
    String? image,
    String? lastMessage,
    String? time,
    String? status,
    String? readAt,
    String? deliveredAt,
    String? createdAt,
    String? sentOrDeliveredCount,
  }) {
    return UserInfoModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      lastMessage: lastMessage ?? this.lastMessage,
      time: time ?? this.time,
      status: status ?? this.status,
      readAt: readAt ?? this.readAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      createdAt: createdAt ?? this.createdAt,
      sentOrDeliveredCount: sentOrDeliveredCount ?? this.sentOrDeliveredCount,
    );
  }
}
