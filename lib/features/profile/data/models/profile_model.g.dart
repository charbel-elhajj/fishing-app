// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map json) => ProfileModel(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      level: $enumDecode(_$LevelsEnumMap, json['level']),
      rating: (json['rating'] as num?)?.toDouble(),
      isVerified: json['isVerified'] as bool,
      completedTrips: (json['completedTrips'] as num).toInt(),
      canceledTrips: (json['canceledTrips'] as num).toInt(),
      memberSince: DateTime.parse(json['memberSince'] as String),
      verifiedId: json['verifiedId'] as bool,
      verifiedEmail: json['verifiedEmail'] as bool,
      verifiedphone: json['verifiedphone'] as bool,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      totalPublishedTrips: (json['totalPublishedTrips'] as num).toInt(),
      email: json['email'] as String,
      phone: json['phone'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      boats:
          (json['boats'] as List<dynamic>).map((e) => BoatModel.fromJson(Map<String, dynamic>.from(e as Map))).toList(),
    );

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) => <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'level': _$LevelsEnumMap[instance.level]!,
      'rating': instance.rating,
      'isVerified': instance.isVerified,
      'completedTrips': instance.completedTrips,
      'canceledTrips': instance.canceledTrips,
      'memberSince': instance.memberSince.toIso8601String(),
      'verifiedId': instance.verifiedId,
      'verifiedEmail': instance.verifiedEmail,
      'verifiedphone': instance.verifiedphone,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'totalPublishedTrips': instance.totalPublishedTrips,
      'email': instance.email,
      'phone': instance.phone,
      'birthDate': instance.birthDate.toIso8601String(),
      'boats': instance.boats.map((e) => e.toJson()).toList(),
    };

const _$LevelsEnumMap = {
  Levels.beginner: 'beginner',
  Levels.intermediate: 'intermediate',
  Levels.advanced: 'advanced',
  Levels.professional: 'professional',
};
