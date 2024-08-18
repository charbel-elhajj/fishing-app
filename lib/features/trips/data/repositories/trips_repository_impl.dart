import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/models/trip_model.dart';
import 'package:fish_mate/features/trips/data/data_sources/trips_remote_data_source.dart';
import 'package:fish_mate/features/trips/domain/repositories/trips_repository.dart';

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
