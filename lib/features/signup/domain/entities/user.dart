import 'package:click_and_fish/core/utils/enums.dart';

class User {
  final String firstName;
  final String lastName;
  final String email;
  final DateTime birthdate;
  final Genders gender;
  final String phone;
  final bool hasVerifiedEmail;
  final String country;
  final String language;

  User({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.birthdate,
    required this.gender,
    required this.phone,
    required this.hasVerifiedEmail,
    required this.country,
    required this.language,
  });
}
