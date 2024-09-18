import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/entities/trip.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/trips/domain/repositories/trips_repository.dart';

class FetchTrips extends UseCase<List<Trip>, NoParams> {
  final TripsRepository repository;

  FetchTrips({required this.repository});

  @override
  Future<Either<Failure, List<Trip>>> call(NoParams params) {
    return repository.fetchTrips();
  }
}
