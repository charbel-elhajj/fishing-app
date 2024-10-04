// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map json) => UserModel(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      birthDate: (json['birthDate'] as num).toInt(),
      gender: $enumDecode(_$GendersEnumMap, json['gender']),
      hasVerifiedEmail: json['hasVerifiedEmail'] as bool,
      country: json['country'] as String,
      language: json['language'] as String,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'birthDate': instance.birthDate,
      'gender': _$GendersEnumMap[instance.gender]!,
      'phone': instance.phone,
      'hasVerifiedEmail': instance.hasVerifiedEmail,
      'country': instance.country,
      'language': instance.language,
    };

const _$GendersEnumMap = {
  Genders.female: 'female',
  Genders.male: 'male',
  Genders.none: 'none',
};
