import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/utils/enums.dart';

class UserRequestModel extends Equatable {
  final bool? hasSubscribedToNewsLetter;
  final String? phone;
  final String? dialCode;
  final String? password;
  final String? firstName;
  final String? lastName;
  final DateTime? birthdate;
  final Genders? gender;
  final Levels? level;
  final String? country;
  final String? language;

  UserRequestModel({
    this.hasSubscribedToNewsLetter,
    this.phone,
    this.dialCode,
    this.password,
    this.firstName,
    this.lastName,
    this.birthdate,
    this.gender,
    this.level,
    this.country,
    this.language,
  });

  @override
  List<Object?> get props => [
        this.hasSubscribedToNewsLetter,
        this.phone,
        this.dialCode,
        this.password,
        this.firstName,
        this.lastName,
        this.birthdate,
        this.gender,
        this.level,
        this.country,
        this.language,
      ];

  @override
  String toString() {
    return {
      'hasSubscribedToNewsLetter': hasSubscribedToNewsLetter,
      'phone': phone,
      'dialCode': dialCode,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'birthdate': birthdate,
      'gender': gender,
      'level': level,
      'country': country,
      'language': language
    }.toString();
  }
}
