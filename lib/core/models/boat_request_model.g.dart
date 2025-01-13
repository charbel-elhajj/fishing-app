// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boat_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BoatRequestModel _$BoatRequestModelFromJson(Map json) => BoatRequestModel(
      type: BoatRequestModel._typeFromJson(json['type'] as Map<String, String>),
      brandAndModel: json['brandAndModel'] as String,
      constructionYear: (json['constructionYear'] as num).toInt(),
      length: MeasureModel.fromJson(Map<String, dynamic>.from(json['length'] as Map)),
      motor: json['motor'] as String,
      nbSeats: (json['nbSeats'] as num).toInt(),
    );

Map<String, dynamic> _$BoatRequestModelToJson(BoatRequestModel instance) => <String, dynamic>{
      'type': BoatRequestModel._typeToJson(instance.type),
      'brandAndModel': instance.brandAndModel,
      'constructionYear': instance.constructionYear,
      'length': instance.length.toJson(),
      'motor': instance.motor,
      'nbSeats': instance.nbSeats,
    };
