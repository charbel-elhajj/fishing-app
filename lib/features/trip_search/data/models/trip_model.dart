import 'package:fish_mate/core/models/fisher_model.dart';
import 'package:fish_mate/core/models/money_model.dart';
import 'package:fish_mate/features/trip_search/data/models/location_model.dart';
import 'package:fish_mate/features/trip_search/domain/entities/trip.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trip_model.g.dart';

@JsonSerializable()
class TripModel implements Trip {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final String boatDetails;
  final List<String> imageUrls;
  final MoneyModel pricePerPerson;
  final int totalPlaces;
  final MoneyModel? addEquipmentPrice;
  final bool areChildrenAccepted;
  final List<FisherModel> participants;
  final FisherModel publisher;
  final LocationModel location;

  TripModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.boatDetails,
    required this.imageUrls,
    required this.pricePerPerson,
    required this.totalPlaces,
    required this.areChildrenAccepted,
    required this.participants,
    required this.publisher,
    required this.location,
    this.addEquipmentPrice,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    return _$TripModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TripModelToJson(this);
}
