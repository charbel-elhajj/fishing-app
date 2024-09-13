import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/models/trip_model.dart';
import 'package:click_and_fish/features/trips/data/data_sources/trips_remote_data_source.dart';
import 'package:click_and_fish/features/trips/domain/repositories/trips_repository.dart';

class TripsRepositoryImpl implements TripsRepository {
  final TripsRemoteDataSource remoteDataSource;

  TripsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<TripModel>>> fetchTrips() async {
    try {
      final result = await remoteDataSource.fetchTrips();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
