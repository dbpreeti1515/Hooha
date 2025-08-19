class UserModel {
  bool? status;
  String? message;
  UserData? data;

  UserModel({this.status, this.message, this.data});

  UserModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}

class UserData {
  String? userId;
  String? firstname;
  String? lastname;
  String? name;
  String? email;
  String? job;
  String? profilePicture;
  List<String>? images;
  String? educationLevel;
  String? zodiacSign;
  String? zodiacImage;
  String? dob;
  String? gender;
  String? bio;
  List<String>? hobbies;
  int? likedProfilesCount;
  String? planName;
  String? credits;

  UserData({
    this.userId,
    this.firstname,
    this.lastname,
    this.name,
    this.email,
    this.job,
    this.profilePicture,
    this.images,
    this.educationLevel,
    this.zodiacSign,
    this.zodiacImage,
    this.dob,
    this.gender,
    this.bio,
    this.hobbies,
    this.likedProfilesCount,
    this.planName,
    this.credits,
  });

  UserData.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    name = json['name'];
    email = json['email'];
    job = json['job'];
    profilePicture = json['profilePicture'];
    images = json['images'] != null ? List<String>.from(json['images']) : [];
    educationLevel = json['educationLevel'];
    zodiacSign = json['zodiacSign'];
    zodiacImage = json['zodiacImage'];
    dob = json['dob'];
    gender = json['gender'];
    bio = json['bio'];
    hobbies = json['hobbies'] != null ? List<String>.from(json['hobbies']) : [];
    likedProfilesCount = json['likedProfilesCount'];
    planName = json['planName'];
    credits = json['credits'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['userId'] = userId;
    map['firstname'] = firstname;
    map['lastname'] = lastname;
    map['name'] = name;
    map['email'] = email;
    map['job'] = job;
    map['profilePicture'] = profilePicture;
    map['images'] = images;
    map['educationLevel'] = educationLevel;
    map['zodiacSign'] = zodiacSign;
    map['zodiacImage'] = zodiacImage;
    map['dob'] = dob;
    map['gender'] = gender;
    map['bio'] = bio;
    map['hobbies'] = hobbies;
    map['likedProfilesCount'] = likedProfilesCount;
    map['planName'] = planName;
    map['credits'] = credits;
    return map;
  }
}
