import 'package:enum_to_string/enum_to_string.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/utils/enums.dart';

class UserRequestModel extends Equatable {
  final bool? hasSubscribedToNewsLetter;
  final String? phone;
  final String? dialCode;
  final String? firstName;
  final String? lastName;
  final DateTime? birthDate;
  final Genders? gender;
  final Levels? level;
  final String? country;
  final String? language;

  UserRequestModel({
    this.hasSubscribedToNewsLetter,
    this.phone,
    this.dialCode,
    this.firstName,
    this.lastName,
    this.birthDate,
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
        this.firstName,
        this.lastName,
        this.birthDate,
        this.gender,
        this.level,
        this.country,
        this.language,
      ];

  @override
  String toString() {
    return toJson().toString();
  }

  Map<String, dynamic> toJson() => {
        'hasSubscribedToNewsLetter': hasSubscribedToNewsLetter,
        'phone': phone,
        'dialCode': dialCode,
        'firstName': firstName,
        'lastName': lastName,
        'birthDate': birthDate?.millisecondsSinceEpoch,
        'gender': EnumToString.convertToString(gender),
        'level': EnumToString.convertToString(level),
        'country': country,
        'language': language
      };
}
