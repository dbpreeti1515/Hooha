class UserDetailModel {
  bool? status;
  String? message;
  Data? data;

  UserDetailModel({this.status, this.message, this.data});

  UserDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? firstName;
  String? lastName;
  String? name;
  List<Null>? images;
  String? profilePicture;
  String? bio;
  String? zodiacSign;
  String? zodiacImage;
  int? age;
  PartnerPreferences? partnerPreferences;
  String? job;
  List<String>? hobbies;
  List<String>? commonHobbies;
  String? location;

  Data(
      {this.id,
      this.firstName,
      this.lastName,
      this.name,
      this.images,
      this.profilePicture,
      this.bio,
      this.zodiacSign,
      this.zodiacImage,
      this.age,
      this.partnerPreferences,
      this.job,
      this.hobbies,
      this.commonHobbies,
      this.location});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    name = json['name'];
    if (json['images'] != null) {
      images = <Null>[];
      json['images'].forEach((v) {
        images!.add(new Null.fromJson(v));
      });
    }
    profilePicture = json['profilePicture'];
    bio = json['bio'];
    zodiacSign = json['zodiacSign'];
    zodiacImage = json['zodiacImage'];
    age = json['age'];
    partnerPreferences = json['partnerPreferences'] != null
        ? new PartnerPreferences.fromJson(json['partnerPreferences'])
        : null;
    job = json['job'];
    hobbies = json['hobbies'].cast<String>();
    commonHobbies = json['commonHobbies'].cast<String>();
    location = json['location'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['name'] = this.name;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    data['profilePicture'] = this.profilePicture;
    data['bio'] = this.bio;
    data['zodiacSign'] = this.zodiacSign;
    data['zodiacImage'] = this.zodiacImage;
    data['age'] = this.age;
    if (this.partnerPreferences != null) {
      data['partnerPreferences'] = this.partnerPreferences!.toJson();
    }
    data['job'] = this.job;
    data['hobbies'] = this.hobbies;
    data['commonHobbies'] = this.commonHobbies;
    data['location'] = this.location;
    return data;
  }
}

class PartnerPreferences {
  AgeRange? ageRange;
  List<String>? gender;

  PartnerPreferences({this.ageRange, this.gender});

  PartnerPreferences.fromJson(Map<String, dynamic> json) {
    ageRange = json['ageRange'] != null
        ? new AgeRange.fromJson(json['ageRange'])
        : null;
    gender = json['gender'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.ageRange != null) {
      data['ageRange'] = this.ageRange!.toJson();
    }
    data['gender'] = this.gender;
    return data;
  }
}

class AgeRange {
  int? min;
  int? max;

  AgeRange({this.min, this.max});

  AgeRange.fromJson(Map<String, dynamic> json) {
    min = json['min'];
    max = json['max'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['min'] = this.min;
    data['max'] = this.max;
    return data;
  }
}
