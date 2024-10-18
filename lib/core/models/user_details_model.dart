import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/models/bank_information_model.dart';
import 'package:click_and_fish/core/models/boat_model.dart';
import 'package:click_and_fish/core/utils/enums.dart';

import 'package:json_annotation/json_annotation.dart';

part 'user_details_model.g.dart';

@JsonSerializable()
class UserDetailsModel implements UserDetails {
  final String firstName;
  final String lastName;
  final int birthDate;
  final String? phone;
  final String? dialCode;
  @JsonKey(fromJson: stringToLevel, toJson: levelToString)
  final Levels level;
  final String country;
  final String language;
  final List<BoatModel> boats;
  final String profilePhoto;
  final bool hasVerifiedIdentity;
  final BankInformationModel bankInformation;

  UserDetailsModel({
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    required this.phone,
    required this.dialCode,
    required this.level,
    required this.country,
    required this.language,
    required this.boats,
    required this.profilePhoto,
    required this.hasVerifiedIdentity,
    required this.bankInformation,
  });

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return _$UserDetailsModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserDetailsModelToJson(this);
}
