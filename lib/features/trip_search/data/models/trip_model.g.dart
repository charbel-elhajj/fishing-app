// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TripModel _$TripModelFromJson(Map json) => TripModel(
      id: json['id'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      boatDetails: json['boatDetails'] as String,
      imageUrls: (json['imageUrls'] as List<dynamic>).map((e) => e as String).toList(),
      pricePerPerson: MoneyModel.fromJson(Map<String, dynamic>.from(json['pricePerPerson'] as Map)),
      totalPlaces: (json['totalPlaces'] as num).toInt(),
      areChildrenAccepted: json['areChildrenAccepted'] as bool,
      participants: (json['participants'] as List<dynamic>)
          .map((e) => FisherModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      publisher: FisherModel.fromJson(Map<String, dynamic>.from(json['publisher'] as Map)),
      location: LocationModel.fromJson(Map<String, dynamic>.from(json['location'] as Map)),
      addEquipmentPrice: json['addEquipmentPrice'] == null
          ? null
          : MoneyModel.fromJson(Map<String, dynamic>.from(json['addEquipmentPrice'] as Map)),
    );

Map<String, dynamic> _$TripModelToJson(TripModel instance) => <String, dynamic>{
      'id': instance.id,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'boatDetails': instance.boatDetails,
      'imageUrls': instance.imageUrls,
      'pricePerPerson': instance.pricePerPerson.toJson(),
      'totalPlaces': instance.totalPlaces,
      'addEquipmentPrice': instance.addEquipmentPrice?.toJson(),
      'areChildrenAccepted': instance.areChildrenAccepted,
      'participants': instance.participants.map((e) => e.toJson()).toList(),
      'publisher': instance.publisher.toJson(),
      'location': instance.location.toJson(),
    };
