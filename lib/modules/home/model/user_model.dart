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
  PartnerPreferences? partnerPreferences;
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
  int? credits;
  bool? isFreePlusPlan;
  int? remainingCallMinutes;
  bool? boostType;
  String? boostStartDate;
  String? boostEndDate;

  UserData({
    this.userId,
    this.firstname,
    this.lastname,
    this.name,
    this.email,
    this.job,
    this.profilePicture,
    this.partnerPreferences,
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
    this.isFreePlusPlan,
    this.remainingCallMinutes,
    this.boostType,
    this.boostStartDate,
    this.boostEndDate,
  });

  UserData.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    name = json['name'];
    email = json['email'];
    job = json['job'];
    profilePicture = json['profilePicture'];
    isFreePlusPlan = json['isFreePlusPlan'];

    partnerPreferences = json['partnerPreferences'] != null
        ? PartnerPreferences.fromJson(json['partnerPreferences'])
        : null;

    images = json['images'] != null ? List<String>.from(json['images']) : [];
    educationLevel = json['educationLevel'];
    zodiacSign = json['zodiacSign'];
    zodiacImage = json['zodiacImage'];
    dob = json['dob'];
    gender = json['gender'];
    bio = json['bio'];
    hobbies = json['hobbies'] != null ? List<String>.from(json['hobbies']) : [];

    // Safely parse likedProfilesCount
    if (json['likedProfilesCount'] is int) {
      likedProfilesCount = json['likedProfilesCount'];
    } else if (json['likedProfilesCount'] is String &&
        json['likedProfilesCount'].toString().isNotEmpty) {
      likedProfilesCount = int.tryParse(json['likedProfilesCount']);
    } else {
      likedProfilesCount = 0;
    }

    planName = json['planName'];

    // Safely parse credits
    if (json['credits'] is int) {
      credits = json['credits'];
    } else if (json['credits'] is String &&
        json['credits'].toString().isNotEmpty) {
      credits = int.tryParse(json['credits']);
    } else {
      credits = 0;
    }

    // Parse remaining call minutes
    if (json['remainingCallMinutes'] is int) {
      remainingCallMinutes = json['remainingCallMinutes'];
    } else if (json['remainingCallMinutes'] is String &&
        json['remainingCallMinutes'].toString().isNotEmpty) {
      remainingCallMinutes = int.tryParse(json['remainingCallMinutes']);
    } else {
      remainingCallMinutes = 0;
    }

    boostType = json['boostType'] ?? false;
    boostStartDate = json['boostStartDate'] ?? "";
    boostEndDate = json['boostEndDate'] ?? "";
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
    map['isFreePlusPlan'] = isFreePlusPlan;
    if (partnerPreferences != null) {
      map['partnerPreferences'] = partnerPreferences!.toJson();
    }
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
    map['remainingCallMinutes'] = remainingCallMinutes;
    map['boostType'] = boostType;
    map['boostStartDate'] = boostStartDate;
    map['boostEndDate'] = boostEndDate;
    return map;
  }
}

class PartnerPreferences {
  final AgeRange? ageRange;
  final List<String>? gender;
  final List<String>? countries;

  PartnerPreferences({
    this.ageRange,
    this.gender,
    this.countries,
  });

  factory PartnerPreferences.fromJson(Map<String, dynamic> json) {
    return PartnerPreferences(
      ageRange:
          json['ageRange'] != null ? AgeRange.fromJson(json['ageRange']) : null,
      gender: (json['gender'] as List?)?.map((e) => e.toString()).toList(),
      countries:
          (json['countries'] as List?)?.map((e) => e.toString()).toList(),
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
  int? min;
  int? max;

  AgeRange({this.min, this.max});

  AgeRange.fromJson(Map<String, dynamic> json) {
    min = json['min'];
    max = json['max'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['min'] = min;
    map['max'] = max;
    return map;
  }
}
