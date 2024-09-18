import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/models/trip_model.dart';
import 'package:click_and_fish/features/trip_search/data/data_sources/trip_search_remote_data_source.dart';
import 'package:click_and_fish/features/trip_search/data/models/location_model.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';
import 'package:click_and_fish/features/trip_search/domain/repositories/trip_search_repository.dart';

class TripSearchRepositoryImpl implements TripSearchRepository {
  TripSearchRepositoryImpl({required this.remoteDataSource});
  final TripSearchRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, List<LocationModel>>> fetchPreviousSearch() async {
    try {
      final result = await remoteDataSource.fetchPreviousSearch();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<Location>>> searchLocation(String params) async {
    try {
      final result = await remoteDataSource.searchLocation(params);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<TripModel>>> searchTrip(
      Location? location, DateTime? date, int? people, int? children) async {
    try {
      final result = await remoteDataSource.searchTrip(location, date, people, children);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
