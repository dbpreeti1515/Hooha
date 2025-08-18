class UserModel {
  bool? status;
  String? message;
  UserData? data;

  UserModel({this.status, this.message, this.data});

  UserModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new UserData.fromJson(json['data']) : null;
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

class UserData {
  String? userId;
  String? name;
  String? profilePicture;
  List<String>? images;
  String? zodiacSign;
  String? zodiacImage;
  String? dob;
  String? gender;
  String? bio;
  List<String>? hobbies;
  int? likedProfilesCount;
  String? planName;
  String? credits;

  UserData(
      {this.userId,
      this.name,
      this.profilePicture,
      this.images,
      this.zodiacSign,
      this.zodiacImage,
      this.dob,
      this.gender,
      this.bio,
      this.hobbies,
      this.likedProfilesCount,
      this.planName,
      this.credits});

  UserData.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    name = json['name'];
    profilePicture = json['profilePicture'];
    images = json['images'].cast<String>();
    zodiacSign = json['zodiacSign'];
    zodiacImage = json['zodiacImage'];
    dob = json['dob'];
    gender = json['gender'];
    bio = json['bio'];
    hobbies = json['hobbies'].cast<String>();
    likedProfilesCount = json['likedProfilesCount'];
    planName = json['planName'];
    credits = json['credits'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['name'] = name;
    data['profilePicture'] = profilePicture;
    data['images'] = images;
    data['zodiacSign'] = zodiacSign;
    data['zodiacImage'] = zodiacImage;
    data['dob'] = dob;
    data['gender'] = gender;
    data['bio'] = bio;
    data['hobbies'] = hobbies;
    data['likedProfilesCount'] = likedProfilesCount;
    data['planName'] = planName;
    data['credits'] = credits;
    return data;
  }
}
