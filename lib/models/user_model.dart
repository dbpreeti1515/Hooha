class UserModel {
  String? id;
  String? name;
  String? email;
  String? phone;
  String? gender;
  String? dob;
  double? height;
  String? location;
  String? jobDescription;
  String? userDescription;
  String? kids;
  bool? isProfileComplete;
  List<String>? describeYourself;
  List<String>? diningRoom;
  List<String>? education;
  List<String>? ethnicity;
  List<String>? religion;
  List<String>? interest;
  List<String>? photos;

  UserModel(
      {this.id,
        this.name,
        this.email,
        this.phone,
        this.gender,
        this.dob,
        this.height,
        this.location,
        this.jobDescription,
        this.userDescription,
        this.kids,
        this.isProfileComplete,
        this.describeYourself,
        this.diningRoom,
        this.education,
        this.ethnicity,
        this.religion,
        this.interest,
        this.photos});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    gender = json['gender'];
    dob = json['dob'];
    height = json['height'];
    location = json['location'];
    jobDescription = json['jobDescription'];
    userDescription = json['userDescription'];
    kids = json['kids'];
    isProfileComplete = json['isProfileComplete'];
    describeYourself = json['describeYourself'].cast<String>();
    diningRoom = json['diningRoom'].cast<String>();
    education = json['education'].cast<String>();
    ethnicity = json['ethnicity'].cast<String>();
    religion = json['religion'].cast<String>();
    interest = json['interest'].cast<String>();
    photos = json['photos'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['height'] = this.height;
    data['location'] = this.location;
    data['jobDescription'] = this.jobDescription;
    data['userDescription'] = this.userDescription;
    data['kids'] = this.kids;
    data['isProfileComplete'] = this.isProfileComplete;
    data['describeYourself'] = this.describeYourself;
    data['diningRoom'] = this.diningRoom;
    data['education'] = this.education;
    data['ethnicity'] = this.ethnicity;
    data['religion'] = this.religion;
    data['interest'] = this.interest;
    data['photos'] = this.photos;
    return data;
  }
}




// class UserModel {
//   String? id;
//   User? user;
//   List<String>? describeYourself;
//   List<String>? diningRoom;
//   List<String>? education;
//   List<String>? ethnicity;
//   List<String>? religion;
//   List<String>? interest;
//   List<String>? photos;
//
//   UserModel(
//       {this.id,
//         this.user,
//         this.describeYourself,
//         this.diningRoom,
//         this.education,
//         this.ethnicity,
//         this.religion,
//         this.interest,
//         this.photos});
//
//   UserModel.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     user = json['user'] != null ? new User.fromJson(json['user']) : null;
//     describeYourself = json['describeYourself'].cast<String>();
//     diningRoom = json['diningRoom'].cast<String>();
//     education = json['education'].cast<String>();
//     ethnicity = json['ethnicity'].cast<String>();
//     religion = json['religion'].cast<String>();
//     interest = json['interest'].cast<String>();
//     photos = json['photos'].cast<String>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     if (this.user != null) {
//       data['user'] = this.user!.toJson();
//     }
//     data['describeYourself'] = this.describeYourself;
//     data['diningRoom'] = this.diningRoom;
//     data['education'] = this.education;
//     data['ethnicity'] = this.ethnicity;
//     data['religion'] = this.religion;
//     data['interest'] = this.interest;
//     data['photos'] = this.photos;
//     return data;
//   }
// }
//
// class User {
//   String? name;
//   String? email;
//   String? phone;
//   String? gender;
//   String? dob;
//   double? height;
//   String? location;
//   String? jobDescription;
//   String? userDescription;
//   String? kids;
//
//   User(
//       {this.name,
//         this.email,
//         this.phone,
//         this.gender,
//         this.dob,
//         this.height,
//         this.location,
//         this.jobDescription,
//         this.userDescription,
//         this.kids});
//
//   User.fromJson(Map<String, dynamic> json) {
//     name = json['name'];
//     email = json['email'];
//     phone = json['phone'];
//     gender = json['gender'];
//     dob = json['dob'];
//     height = json['height'];
//     location = json['location'];
//     jobDescription = json['jobDescription'];
//     userDescription = json['userDescription'];
//     kids = json['kids'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['name'] = this.name;
//     data['email'] = this.email;
//     data['phone'] = this.phone;
//     data['gender'] = this.gender;
//     data['dob'] = this.dob;
//     data['height'] = this.height;
//     data['location'] = this.location;
//     data['jobDescription'] = this.jobDescription;
//     data['userDescription'] = this.userDescription;
//     data['kids'] = this.kids;
//     return data;
//   }
// }