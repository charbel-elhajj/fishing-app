import 'package:click_and_fish/core/entities/address.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/models/address_model.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trip_request_model.g.dart';

@JsonSerializable()
class TripRequestModel implements TripRequest {
  final String? boatId;
  final AddressModel? address;
  final int? startTime;
  final int? endTime;
  final List<String>? fishingTypes;
  final String? description;

  @JsonKey(fromJson: stringToLevelList, toJson: levelToStringList)
  final List<Levels>? acceptedLevels;
  final int? nbSeats;
  final int? seatPrice;
  final bool? acceptsChildren;
  final int? maxChildren;
  final int? childSeatPrice;
  final bool? providesEquipment;
  final int? equipmentPrice;

  TripRequestModel({
    required this.boatId,
    required this.address,
    required this.startTime,
    required this.endTime,
    required this.fishingTypes,
    required this.acceptedLevels,
    required this.nbSeats,
    required this.seatPrice,
    required this.acceptsChildren,
    required this.maxChildren,
    required this.providesEquipment,
    this.description,
    this.childSeatPrice,
    this.equipmentPrice,
  });

  factory TripRequestModel.fromJson(Map<String, dynamic> json) {
    return _$TripRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TripRequestModelToJson(this);

  @override
  bool get hasAllInfo => ![
        boatId,
        address,
        startTime,
        endTime,
        fishingTypes,
        acceptedLevels,
        nbSeats,
        seatPrice,
        acceptsChildren,
        maxChildren,
      ].contains(null);

  @override
  TripRequest copyWith({
    String? boatId,
    Address? address,
    int? startTime,
    int? endTime,
    List<String>? fishingTypes,
    String? description,
    List<Levels>? acceptedLevels,
    int? nbSeats,
    int? seatPrice,
    bool? acceptsChildren,
    int? maxChildren,
    int? childSeatPrice,
    bool? providesEquipment,
    int? equipmentPrice,
  }) {
    return this;
  }
}
