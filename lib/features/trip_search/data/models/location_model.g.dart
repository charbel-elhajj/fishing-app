// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map json) => LocationModel(
      id: json['id'] as String,
      city: json['city'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) => <String, dynamic>{
      'id': instance.id,
      'city': instance.city,
      'description': instance.description,
    };
