import 'package:click_and_fish/core/entities/address.dart';
import 'package:click_and_fish/core/utils/enums.dart';

class TripRequest {
  final String boatId;
  final Address address;
  final int startTime;
  final int endTime;
  final List<String> fishingTypes;
  final String? description;
  final List<Levels> acceptedLevels;
  final int nbSeats;
  final int seatPrice;
  final bool acceptsChildren;
  final int maxChildren;
  final int? childSeatPrice;
  final bool providesEquipment;
  final int? equipmentPrice;

  TripRequest({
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
}
