import 'package:equatable/equatable.dart';

class UserRequest extends Equatable {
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

  UserRequest({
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

  UserRequest copyWith({
    String? email,
    bool? hasSubscribedToNewsLetter,
    String? phone,
    String? dialCode,
    String? password,
    String? firstName,
    String? lastName,
    DateTime? birthdate,
    Genders? gender,
    Levels? level,
  }) {
    return UserRequest(
      email: email ?? this.email,
      hasSubscribedToNewsLetter: hasSubscribedToNewsLetter ?? this.hasSubscribedToNewsLetter,
      phone: phone ?? this.phone,
      dialCode: dialCode ?? this.dialCode,
      password: password ?? this.password,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      level: level ?? this.level,
    );
  }

  UserRequest deleteField({
    bool email = false,
    bool hasSubscribedToNewsLetter = false,
    bool phone = false,
    bool dialCode = false,
    bool password = false,
    bool firstName = false,
    bool lastName = false,
    bool birthdate = false,
    bool gender = false,
    bool level = false,
  }) {
    return UserRequest(
      email: email ? null : this.email,
      hasSubscribedToNewsLetter: hasSubscribedToNewsLetter ? null : this.hasSubscribedToNewsLetter,
      phone: phone ? null : this.phone,
      dialCode: dialCode ? null : this.dialCode,
      password: password ? null : this.password,
      firstName: firstName ? null : this.firstName,
      lastName: lastName ? null : this.lastName,
      birthdate: birthdate ? null : this.birthdate,
      gender: gender ? null : this.gender,
      level: level ? null : this.level,
    );
  }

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

enum Genders { female, male, none }

enum Levels { beginner, intermediate, advanced, professional }
