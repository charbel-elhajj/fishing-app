import 'package:click_and_fish/core/entities/bank_information.dart';
import 'package:click_and_fish/core/entities/boat.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:equatable/equatable.dart';

class UserDetails extends Equatable {
  final String firstName;
  final String lastName;
  final int birthDate;
  final String? phone;
  final String? dialCode;
  final Levels level;
  final String country;
  final String language;
  final List<Boat>? boats;
  final String? profilePhoto;
  final bool hasVerifiedIdentity;
  final BankInformation? bankInformation;

  UserDetails({
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    required this.level,
    required this.country,
    required this.language,
    required this.boats,
    required this.hasVerifiedIdentity,
    this.bankInformation,
    this.phone,
    this.dialCode,
    this.profilePhoto,
  });

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        birthDate,
        level,
        country,
        language,
        boats,
        hasVerifiedIdentity,
        bankInformation,
        phone,
        dialCode,
        profilePhoto,
      ];

  bool get hasPhoneNumber => phone != null && dialCode != null;

  bool get hasBoats => boats?.isNotEmpty ?? false;
}
