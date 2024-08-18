import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/entities/trip.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/trips/domain/repositories/trips_repository.dart';

class FetchTrips extends UseCase<List<Trip>, NoParams> {
  final TripsRepository repository;

  FetchTrips({required this.repository});

  @override
  Future<Either<Failure, List<Trip>>> call(NoParams params) {
    return repository.fetchTrips();
  }
}
