class UserModel {
  final String uid;
  final String email;
  final String? phoneNumber;
  final String name;
  final String? profileImageUrl;

  UserModel({
    required this.uid,
    required this.email,
    this.phoneNumber,
    required this.name,
    this.profileImageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'phoneNumber': phoneNumber,
      'name': name,
      'profileImageUrl': profileImageUrl,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      phoneNumber: map['phoneNumber'],
      name: map['name'] ?? '',
      profileImageUrl: map['profileImageUrl'],
    );
  }
}
