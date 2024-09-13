import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';

class TripSearchRequest {
  final int? people;
  final int? children;
  final DateTime? date;
  final Location? location;

  TripSearchRequest({
    required this.people,
    required this.children,
    required this.date,
    required this.location,
  });
}
