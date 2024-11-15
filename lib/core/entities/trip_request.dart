import 'package:click_and_fish/core/entities/address.dart';
import 'package:click_and_fish/core/models/trip_request_model.dart';
import 'package:click_and_fish/core/utils/enums.dart';

class TripRequest implements TripRequestModel {
  final String? boatId;
  final Address? address;
  final int? startTime;
  final int? endTime;
  final List<String>? fishingTypes;
  final String? description;
  final List<Levels>? acceptedLevels;
  final int? nbSeats;
  final int? seatPrice;
  final bool? acceptsChildren;
  final int? maxChildren;
  final int? childSeatPrice;
  final bool? providesEquipment;
  final int? equipmentPrice;

  TripRequest({
    this.boatId,
    this.address,
    this.startTime,
    this.endTime,
    this.fishingTypes,
    this.acceptedLevels,
    this.nbSeats,
    this.seatPrice,
    this.acceptsChildren,
    this.maxChildren,
    this.providesEquipment,
    this.description,
    this.childSeatPrice,
    this.equipmentPrice,
  });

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
    return TripRequest(
      boatId: boatId ?? this.boatId,
      address: address ?? this.address,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      fishingTypes: fishingTypes ?? this.fishingTypes,
      acceptedLevels: acceptedLevels ?? this.acceptedLevels,
      nbSeats: nbSeats ?? this.nbSeats,
      seatPrice: seatPrice ?? this.seatPrice,
      acceptsChildren: acceptsChildren ?? this.acceptsChildren,
      maxChildren: maxChildren ?? this.maxChildren,
      providesEquipment: providesEquipment ?? this.providesEquipment,
      description: description ?? this.description,
      childSeatPrice: childSeatPrice ?? this.childSeatPrice,
      equipmentPrice: equipmentPrice ?? this.equipmentPrice,
    );
  }

  bool get hasAllInfo {
    final requiredParams = [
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
    ];

    return !(requiredParams.contains(null));
  }

  @override
  Map<String, dynamic> toJson() => {};
}
