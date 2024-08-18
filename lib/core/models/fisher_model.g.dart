// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fisher_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FisherModel _$FisherModelFromJson(Map json) => FisherModel(
      firstName: json['firstName'] as String,
      LastName: json['LastName'] as String,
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
    );

Map<String, dynamic> _$FisherModelToJson(FisherModel instance) => <String, dynamic>{
      'firstName': instance.firstName,
      'LastName': instance.LastName,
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
    };

const _$LevelsEnumMap = {
  Levels.beginner: 'beginner',
  Levels.intermediate: 'intermediate',
  Levels.advanced: 'advanced',
  Levels.professional: 'professional',
};
