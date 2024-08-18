import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/features/trip_search/domain/entities/location.dart';
import 'package:fish_mate/features/trip_search/domain/entities/trip.dart';

abstract class TripSearchRepository {
  Future<Either<Failure, List<Location>>> fetchPreviousSearch();

  Future<Either<Failure, List<Location>>> searchLocation(String params);

  Future<Either<Failure, List<Trip>>> searchTrip(Location? location, DateTime? date, int? people, int? children);
}
