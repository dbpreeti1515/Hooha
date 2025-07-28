class User {
  int? id;
  String? email;
  String? token;

  User({
    this.id,
    this.email,
    this.token,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['token'] = token;
    return data;
  }

  static User empty() => User();

  @override
  String toString() {
    return 'User(id: $id, email: $email, token: $token)';
  }
}


// class User {
//   int? id;
//   String? name;
//   String? token;
//   String? email;
//   String? weight;
//   String? height;
//   String? gender;
//   String? dob;
//   String? mobileNumber;
//   String? profileImage;
//   bool? notificationStatus;
//   int? subadminId;
//   String? createdAt;
//
//   User({
//     this.id,
//     this.name,
//     this.token,
//     this.email,
//     this.weight,
//     this.height,
//     this.gender,
//     this.dob,
//     this.mobileNumber,
//     this.profileImage,
//     this.notificationStatus,
//     this.subadminId,
//     this.createdAt,
//   });
//
//   User.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     token = json['token'];
//     email = json['email'];
//     weight = json['weight'];
//     height = json['height'];
//     gender = json['gender'];
//     dob = json['dob'];
//     mobileNumber = json['mobile_number'];
//     profileImage = json['profile_image'];
//     notificationStatus = json['notification_status'];
//     subadminId = json['subadmin_id'];
//     createdAt = json['created_date'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['name'] = name;
//     data['token'] = token;
//     data['email'] = email;
//     data['weight'] = weight;
//     data['height'] = height;
//     data['gender'] = gender;
//     data['dob'] = dob;
//     data['mobile_number'] = mobileNumber;
//     data['profile_image'] = profileImage;
//     data['notification_status'] = notificationStatus;
//     data['subadmin_id'] = subadminId;
//     data['created_date'] = createdAt;
//     return data;
//   }
//
//   static User empty() => User();
//
//   @override
//   String toString() {
//     return 'User(id: $id, name: $name, token: $token, email: $email, weight: $weight, height: $height, gender: $gender, dob: $dob, mobileNumber: $mobileNumber, profileImage: $profileImage)';
//   }
// }