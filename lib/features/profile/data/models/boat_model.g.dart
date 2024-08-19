// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BoatModel _$BoatModelFromJson(Map json) => BoatModel(
      images: (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      type: $enumDecode(_$BoatTypesEnumMap, json['type']),
      name: json['name'] as String,
      year: (json['year'] as num).toInt(),
      length: (json['length'] as num).toDouble(),
    );

Map<String, dynamic> _$BoatModelToJson(BoatModel instance) => <String, dynamic>{
      'images': instance.images,
      'type': _$BoatTypesEnumMap[instance.type]!,
      'name': instance.name,
      'year': instance.year,
      'length': instance.length,
    };

const _$BoatTypesEnumMap = {
  BoatTypes.sailboat: 'sailboat',
  BoatTypes.motorboat: 'motorboat',
  BoatTypes.yacht: 'yacht',
};
