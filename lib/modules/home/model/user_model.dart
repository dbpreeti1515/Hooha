class UserModel {
  UserModel({
    String? userId,
    String? name,
    String? profilePicture,
    String? zodiacSign,
    String? zodiacImage,
    String? dob,
    List<String>? hobbies,
    num? likedProfilesCount,
    String? planName,
    String? credits,
  }) {
    _userId = userId;
    _name = name;
    _profilePicture = profilePicture;
    _zodiacSign = zodiacSign;
    _zodiacImage = zodiacImage;
    _dob = dob;
    _hobbies = hobbies;
    _likedProfilesCount = likedProfilesCount;
    _planName = planName;
    _credits = credits;
  }

  UserModel.fromJson(dynamic json) {
    _userId = json['userId'];
    _name = json['name'];
    _profilePicture = json['profilePicture'];
    _zodiacSign = json['zodiacSign'];
    _zodiacImage = json['zodiacImage'];
    _dob = json['dob'];
    _hobbies = json['hobbies'] != null
        ? json['hobbies'].cast<String>()
        : [];
    _likedProfilesCount = json['likedProfilesCount'];
    _planName = json['planName'];
    _credits = json['credits'];
  }
  String? _userId;
  String? _name;
  String? _profilePicture;
  String? _zodiacSign;
  String? _zodiacImage;
  String? _dob;
  List<String>? _hobbies;
  num? _likedProfilesCount;
  String? _planName;
  String? _credits;
  UserModel copyWith({
    String? userId,
    String? name,
    String? profilePicture,
    String? zodiacSign,
    String? zodiacImage,
    String? dob,
    List<String>? hobbies,
    num? likedProfilesCount,
    String? planName,
    String? credits,
  }) =>
      UserModel(
        userId: userId ?? _userId,
        name: name ?? _name,
        profilePicture: profilePicture ?? _profilePicture,
        zodiacSign: zodiacSign ?? _zodiacSign,
        zodiacImage: zodiacImage ?? _zodiacImage,
        dob: dob ?? _dob,
        hobbies: hobbies ?? _hobbies,
        likedProfilesCount: likedProfilesCount ?? _likedProfilesCount,
        planName: planName ?? _planName,
        credits: credits ?? _credits,
      );
  String? get userId => _userId;
  String? get name => _name;
  String? get profilePicture => _profilePicture;
  String? get zodiacSign => _zodiacSign;
  String? get zodiacImage => _zodiacImage;
  String? get dob => _dob;
  List<String>? get hobbies => _hobbies;
  num? get likedProfilesCount => _likedProfilesCount;
  String? get planName => _planName;
  String? get credits => _credits;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = _userId;
    map['name'] = _name;
    map['profilePicture'] = _profilePicture;
    map['zodiacSign'] = _zodiacSign;
    map['zodiacImage'] = _zodiacImage;
    map['dob'] = _dob;
    map['hobbies'] = _hobbies;
    map['likedProfilesCount'] = _likedProfilesCount;
    map['planName'] = _planName;
    map['credits'] = _credits;
    return map;
  }
}
