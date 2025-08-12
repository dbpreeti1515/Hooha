class DummyUser {
  final String name;
  final int age;
  final String image;
  final String zodiacIcon;

  DummyUser({
    required this.name,
    required this.age,
    required this.image,
    required this.zodiacIcon,
  });
}


// ==== Mathed User Model ==== create by kk
class MatchedUser {
  final String id;
  final String name;
  final String profilePicture;
  final int age;
  final String zodiacSign;
  final String zodiacImage;
  final bool specialIcon;

  MatchedUser({
    required this.id,
    required this.name,
    required this.profilePicture,
    required this.age,
    required this.zodiacSign,
    required this.zodiacImage,
    required this.specialIcon,
  });

  // Factory constructor to create a MatchedUser from a JSON object
  factory MatchedUser.fromJson(Map<String, dynamic> json) {
    return MatchedUser(
      id: json['id'],
      name: json['name'],
      profilePicture: json['profilePicture'],
      age: json['age'],
      zodiacSign: json['zodiacSign'],
      zodiacImage: json['zodiacImage'],
      specialIcon: json['specialIcon'],
    );
  }

  // Convert MatchedUser to a JSON object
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


