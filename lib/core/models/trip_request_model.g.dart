// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TripRequestModel _$TripRequestModelFromJson(Map json) => TripRequestModel(
      boatId: json['boatId'] as String?,
      address: json['address'] == null
          ? null
          : AddressRequestModel.fromJson(Map<String, dynamic>.from(json['address'] as Map)),
      startTime: (json['startTime'] as num?)?.toInt(),
      endTime: (json['endTime'] as num?)?.toInt(),
      fishingTypes: (json['fishingTypes'] as List<dynamic>?)?.map((e) => e as String).toList(),
      acceptedLevels: stringToLevelListNullable(json['acceptedLevels'] as List<String>?),
      nbSeats: (json['nbSeats'] as num?)?.toInt(),
      seatPrice: (json['seatPrice'] as num?)?.toInt(),
      acceptsChildren: json['acceptsChildren'] as bool?,
      maxChildren: (json['maxChildren'] as num?)?.toInt(),
      providesEquipment: json['providesEquipment'] as bool?,
      description: json['description'] as String?,
      childSeatPrice: (json['childSeatPrice'] as num?)?.toInt(),
      equipmentPrice: (json['equipmentPrice'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TripRequestModelToJson(TripRequestModel instance) => <String, dynamic>{
      'boatId': instance.boatId,
      'address': instance.address?.toJson(),
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'fishingTypes': instance.fishingTypes,
      'description': instance.description,
      'acceptedLevels': levelToStringListNullable(instance.acceptedLevels),
      'nbSeats': instance.nbSeats,
      'seatPrice': instance.seatPrice,
      'acceptsChildren': instance.acceptsChildren,
      'maxChildren': instance.maxChildren,
      'childSeatPrice': instance.childSeatPrice,
      'providesEquipment': instance.providesEquipment,
      'equipmentPrice': instance.equipmentPrice,
    };
