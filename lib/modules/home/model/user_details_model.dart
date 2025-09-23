class UserDetailsModel {
  final bool? status;
  final String? message;
  final UserDataModel? data;

  UserDetailsModel({
    this.status,
    this.message,
    this.data,
  });

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserDetailsModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? UserDataModel.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class UserDataModel {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? name;
  final String? gender;
  final List<String>? images;
  final String? profilePicture;
  final String? bio;
  final String? zodiacSign;
  final String? zodiacImage;
  final int? age;
  final int? matchPercentage;
  final PartnerPreferences? partnerPreferences;
  final String? job;
  final List<String>? hobbies;
  final List<String>? commonHobbies;
  final String? location;

  UserDataModel({
    this.id,
    this.firstName,
    this.lastName,
    this.name,
    this.gender,
    this.images,
    this.profilePicture,
    this.bio,
    this.zodiacSign,
    this.zodiacImage,
    this.age,
    this.matchPercentage,
    this.partnerPreferences,
    this.job,
    this.hobbies,
    this.commonHobbies,
    this.location,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      name: json['name'],
      gender: json['gender'],
      images: (json['images'] as List?)?.map((e) => e.toString()).toList(),
      profilePicture: json['profilePicture'],
      bio: json['bio'],
      zodiacSign: json['zodiacSign'],
      zodiacImage: json['zodiacImage'],
      age: json['age'],
      matchPercentage: json['matchPercentage'],
      partnerPreferences: json['partnerPreferences'] != null
          ? PartnerPreferences.fromJson(json['partnerPreferences'])
          : null,
      job: json['job'],
      hobbies: (json['hobbies'] as List?)?.map((e) => e.toString()).toList(),
      commonHobbies:
          (json['commonHobbies'] as List?)?.map((e) => e.toString()).toList(),
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'name': name,
      'gender': gender,
      'images': images,
      'profilePicture': profilePicture,
      'bio': bio,
      'zodiacSign': zodiacSign,
      'zodiacImage': zodiacImage,
      'age': age,
      'matchPercentage': matchPercentage,
      'partnerPreferences': partnerPreferences?.toJson(),
      'job': job,
      'hobbies': hobbies,
      'commonHobbies': commonHobbies,
      'location': location,
    };
  }
}

class PartnerPreferences {
  final AgeRange? ageRange;
  final List<String>? gender;
  final List<String>? countries;

  PartnerPreferences({
    this.ageRange,
    this.gender,
    this.countries
  });

  factory PartnerPreferences.fromJson(Map<String, dynamic> json) {
    return PartnerPreferences(
      ageRange:
          json['ageRange'] != null ? AgeRange.fromJson(json['ageRange']) : null,
      gender: (json['gender'] as List?)?.map((e) => e.toString()).toList(),
      countries: (json['countries'] as List?)?.map((e) => e.toString()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ageRange': ageRange?.toJson(),
      'gender': gender,
      'countries': countries,
    };
  }
}

class AgeRange {
  final int? min;
  final int? max;

  AgeRange({
    this.min,
    this.max,
  });

  factory AgeRange.fromJson(Map<String, dynamic> json) {
    return AgeRange(
      min: json['min'],
      max: json['max'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'min': min,
      'max': max,
    };
  }
}
