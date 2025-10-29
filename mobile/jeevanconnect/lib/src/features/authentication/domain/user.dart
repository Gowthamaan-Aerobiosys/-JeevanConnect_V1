import 'package:objectbox/objectbox.dart';

@Entity()
class User {
  @Id()
  int id = 0; // ObjectBox requires an integer ID
  final String uuid;
  String firstName;
  String lastName;
  String registrationNumber;
  String? gender;
  int? age;
  String token;
  String email;

  // Constructor
  User({
    required this.uuid,
    required this.firstName,
    required this.lastName,
    required this.registrationNumber,
    this.gender,
    this.age,
    required this.token,
    required this.email,
  });

  // Factory constructor to create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uuid: json['user']['id'],
      firstName: json['user']['first_name'],
      lastName: json['user']['last_name'],
      registrationNumber: json['user']['registration_number'],
      gender: json['user']['gender'],
      age: json['user']['age'],
      token: json['tokens'],
      email: json['user']['email'],
    );
  }

  // Convert User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': uuid,
      'first_name': firstName,
      'last_name': lastName,
      'registration_number': registrationNumber,
      'gender': gender,
      'age': age,
      'tokens': token,
      'email': email,
    };
  }

  // Helper method to get full name
  String get fullName => '$firstName $lastName';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.email == email &&
        other.registrationNumber == registrationNumber;
  }

  @override
  int get hashCode => email.hashCode;
}
