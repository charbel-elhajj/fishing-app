import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/signup/domain/entities/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel implements User {
  final String firstName;
  final String lastName;
  final String email;
  final int birthDate;
  final Genders gender;
  final String phone;
  final bool hasVerifiedEmail;
  final String country;
  final String language;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.birthDate,
    required this.gender,
    required this.phone,
    required this.hasVerifiedEmail,
    required this.country,
    required this.language,
  });

  @override
  DateTime get birthdate => DateTime.fromMicrosecondsSinceEpoch(birthDate);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return _$UserModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
