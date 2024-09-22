import 'package:click_and_fish/core/models/user_request_model.dart';
import 'package:click_and_fish/core/utils/enums.dart';

class UserRequest extends UserRequestModel {
  UserRequest({
    super.hasSubscribedToNewsLetter = true,
    super.phone,
    super.dialCode,
    super.firstName,
    super.lastName,
    super.birthdate,
    super.gender,
    super.level,
    super.country,
    super.language,
  });

  UserRequest copyWith({
    bool? hasSubscribedToNewsLetter,
    String? phone,
    String? dialCode,
    String? firstName,
    String? lastName,
    DateTime? birthdate,
    Genders? gender,
    Levels? level,
    String? country,
    String? language,
  }) {
    return UserRequest(
      hasSubscribedToNewsLetter: hasSubscribedToNewsLetter ?? this.hasSubscribedToNewsLetter,
      phone: phone ?? this.phone,
      dialCode: dialCode ?? this.dialCode,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      level: level ?? this.level,
      country: country ?? this.country,
      language: language ?? this.language,
    );
  }

  UserRequest deleteField({
    bool email = false,
    bool hasSubscribedToNewsLetter = false,
    bool phone = false,
    bool dialCode = false,
    bool firstName = false,
    bool lastName = false,
    bool birthdate = false,
    bool gender = false,
    bool level = false,
    bool country = false,
    bool language = false,
  }) {
    return UserRequest(
      hasSubscribedToNewsLetter: hasSubscribedToNewsLetter ? null : this.hasSubscribedToNewsLetter,
      phone: phone ? null : this.phone,
      dialCode: dialCode ? null : this.dialCode,
      firstName: firstName ? null : this.firstName,
      lastName: lastName ? null : this.lastName,
      birthdate: birthdate ? null : this.birthdate,
      gender: gender ? null : this.gender,
      level: level ? null : this.level,
      country: country ? null : this.country,
      language: language ? null : this.language,
    );
  }

  bool get isComplete => ![
        hasSubscribedToNewsLetter,
        firstName,
        lastName,
        birthdate,
        gender,
        level,
        country,
        language,
      ].contains(null);
}
