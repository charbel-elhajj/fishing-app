import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/utils/enums.dart';

class UserRequestModel extends Equatable {
  final String? email;
  final bool? hasSubscribedToNewsLetter;
  final String? phone;
  final String? dialCode;
  final String? password;
  final String? firstName;
  final String? lastName;
  final DateTime? birthdate;
  final Genders? gender;
  final Levels? level;

  UserRequestModel({
    this.email,
    this.hasSubscribedToNewsLetter,
    this.phone,
    this.dialCode,
    this.password,
    this.firstName,
    this.lastName,
    this.birthdate,
    this.gender,
    this.level,
  });

  @override
  List<Object?> get props => [
        this.email,
        this.hasSubscribedToNewsLetter,
        this.phone,
        this.dialCode,
        this.password,
        this.firstName,
        this.lastName,
        this.birthdate,
        this.gender,
        this.level,
      ];

  @override
  String toString() {
    return {
      'email': email,
      'hasSubscribedToNewsLetter': hasSubscribedToNewsLetter,
      'phone': phone,
      'dialCode': dialCode,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'birthdate': birthdate,
      'gender': gender,
      'level': level,
    }.toString();
  }
}
