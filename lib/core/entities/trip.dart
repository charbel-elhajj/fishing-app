import 'package:click_and_fish/core/entities/fisher.dart';
import 'package:click_and_fish/core/entities/money.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';

class Trip {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final String boatDetails;
  final List<String> imageUrls;
  final Money pricePerPerson;
  final int totalPlaces;
  final Money? addEquipmentPrice;
  final bool areChildrenAccepted;
  final List<Fisher> participants;
  final Fisher publisher;
  final Location location;

  Trip({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.boatDetails,
    required this.imageUrls,
    required this.pricePerPerson,
    required this.totalPlaces,
    required this.addEquipmentPrice,
    required this.areChildrenAccepted,
    required this.participants,
    required this.publisher,
    required this.location,
  });
}
