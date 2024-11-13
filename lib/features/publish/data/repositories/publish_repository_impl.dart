import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/models/trip_type_model.dart';
import 'package:click_and_fish/features/publish/data/data_sources/publish_local_data_source.dart';
import 'package:click_and_fish/features/publish/data/data_sources/publish_remote_data_source.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:dartz/dartz.dart';

class PublishRepositoryImpl implements PublishRepository {
  final PublishRemoteDataSource remoteDataSource;
  final PublishLocalDataSource localDataSource;

  PublishRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Null>> markOptionalInformation() async {
    try {
      await localDataSource.markOptionalInformation();

      return Right(null);
    } on Exception catch (_) {
      return Left(LocalDBFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> checkOptionalInformation() async {
    try {
      final result = await localDataSource.checkOptionalInformation();

      return Right(result);
    } on Exception catch (_) {
      return Left(LocalDBFailure());
    }
  }

  @override
  Future<Either<Failure, List<TripTypeModel>>> fetchFishingTypes() async {
    try {
      final result = await remoteDataSource.fetchFishingTypes();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
