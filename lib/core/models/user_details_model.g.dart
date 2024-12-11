// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDetailsModel _$UserDetailsModelFromJson(Map json) => UserDetailsModel(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      birthDate: (json['birthDate'] as num).toInt(),
      level: stringToLevel(json['level'] as String),
      country: json['country'] as String,
      language: json['language'] as String,
      hasVerifiedIdentity: json['hasVerifiedIdentity'] as bool,
      boats: (json['boats'] as List<dynamic>?)
          ?.map((e) => BoatModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      bankInformation: json['bankInformation'] == null
          ? null
          : BankInformationModel.fromJson(Map<String, dynamic>.from(json['bankInformation'] as Map)),
      phone: json['phone'] as String?,
      dialCode: json['dialCode'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
    );

Map<String, dynamic> _$UserDetailsModelToJson(UserDetailsModel instance) => <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'birthDate': instance.birthDate,
      'phone': instance.phone,
      'dialCode': instance.dialCode,
      'level': levelToString(instance.level),
      'country': instance.country,
      'language': instance.language,
      'boats': instance.boats?.map((e) => e.toJson()).toList(),
      'profilePhoto': instance.profilePhoto,
      'hasVerifiedIdentity': instance.hasVerifiedIdentity,
      'bankInformation': instance.bankInformation?.toJson(),
    };
