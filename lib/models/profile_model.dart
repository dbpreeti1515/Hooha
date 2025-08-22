class ProfileModel {
  final String id;
  final String name;
  final String profilePicture;
  final int age;
  final String zodiacSign;
  final String zodiacImage;
  final bool specialIcon;

  ProfileModel({
    required this.id,
    required this.name,
    required this.profilePicture,
    required this.age,
    required this.zodiacSign,
    required this.zodiacImage,
    required this.specialIcon,
  });

  // Factory constructor to create a ProfileModel from a JSON object
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      name: json['name'],
      profilePicture: json['profilePicture'],
      age: json['age'],
      zodiacSign: json['zodiacSign'],
      zodiacImage: json['zodiacImage'],
      specialIcon: json['specialIcon'],
    );
  }

  // Convert ProfileModel to a JSON object
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'profilePicture': profilePicture,
      'age': age,
      'zodiacSign': zodiacSign,
      'zodiacImage': zodiacImage,
      'specialIcon': specialIcon,
    };
  }
}