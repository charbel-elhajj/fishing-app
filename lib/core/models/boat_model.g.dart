// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BoatModel _$BoatModelFromJson(Map json) => BoatModel(
      id: json['id'] as String,
      boatType: BoatTypeModel.fromJson(Map<String, dynamic>.from(json['boatType'] as Map)),
      brandAndModel: json['brandAndModel'] as String,
      constructionYear: (json['constructionYear'] as num).toInt(),
      length: MeasureModel.fromJson(Map<String, dynamic>.from(json['length'] as Map)),
      motor: json['motor'] as String,
      nbSeats: (json['nbSeats'] as num).toInt(),
      photos: (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$BoatModelToJson(BoatModel instance) => <String, dynamic>{
      'id': instance.id,
      'boatType': instance.boatType.toJson(),
      'brandAndModel': instance.brandAndModel,
      'constructionYear': instance.constructionYear,
      'length': instance.length.toJson(),
      'motor': instance.motor,
      'nbSeats': instance.nbSeats,
      'photos': instance.photos,
    };
