import 'package:fish_mate/core/models/user_request_model.dart';
import 'package:fish_mate/core/utils/enums.dart';

class UserRequest extends UserRequestModel {
  UserRequest({
    super.email,
    super.hasSubscribedToNewsLetter,
    super.phone,
    super.dialCode,
    super.password,
    super.firstName,
    super.lastName,
    super.birthdate,
    super.gender,
    super.level,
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

  bool get isComplete => !props.contains(null);
}
