import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/entities/trip.dart';
import 'package:fish_mate/core/error/failures.dart';

abstract class TripsRepository {
  Future<Either<Failure, List<Trip>>> fetchTrips();
}
