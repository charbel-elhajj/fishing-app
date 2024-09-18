import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/entities/trip.dart';
import 'package:click_and_fish/core/error/failures.dart';

abstract class TripsRepository {
  Future<Either<Failure, List<Trip>>> fetchTrips();
}
