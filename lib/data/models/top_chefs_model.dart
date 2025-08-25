class TopChef {
  final int id;
  final String username;
  final String firstName;
  final String lastName;
  final String profilePhoto;

  TopChef({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.profilePhoto,
  });

  factory TopChef.fromJson(Map<String, dynamic> json) {
    return TopChef(
      id: json['id'] as int,
      username: json['username'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      profilePhoto: json['profilePhoto'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'firstName': firstName,
      'lastName': lastName,
      'profilePhoto': profilePhoto,
    };
  }
}
