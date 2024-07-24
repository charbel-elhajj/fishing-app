import 'package:equatable/equatable.dart';

class UserRequest extends Equatable {
  final String? email;
  final bool? hasSubscribedToNewsLetter;
  final String? phone;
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
      password: password ?? this.password,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      level: level ?? this.level,
    );
  }

  @override
  List<Object?> get props => [
        this.email,
        this.hasSubscribedToNewsLetter,
        this.phone,
        this.password,
        this.firstName,
        this.lastName,
        this.birthdate,
        this.gender,
        this.level,
      ];
}

enum Genders { male, female, none }

enum Levels { beginner, intermediate, advanced, professional }
