import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';
import 'package:click_and_fish/core/entities/trip.dart';

abstract class TripSearchRepository {
  Future<Either<Failure, List<Location>>> fetchPreviousSearch();

  Future<Either<Failure, List<Location>>> searchLocation(String params);

  Future<Either<Failure, List<Trip>>> searchTrip(Location? location, DateTime? date, int? people, int? children);
}
