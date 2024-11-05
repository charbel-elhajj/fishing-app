import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/models/boat_request_model.dart';
import 'package:click_and_fish/core/models/boat_type_model.dart';
import 'package:click_and_fish/features/boats/data/data_sources/boats_remote_data_source.dart';
import 'package:click_and_fish/features/boats/domain/repositories/boats_repository.dart';
import 'package:dartz/dartz.dart';

class BoatsRepositoryImpl implements BoatsRepository {
  final BoatsRemoteDataSource remoteDataSource;

  BoatsRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, List<BoatTypeModel>>> fetchBoatTypes() async {
    try {
      final result = await remoteDataSource.fetchBoatTypes();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> submitBoat(BoatRequestModel request) async {
    try {
      await remoteDataSource.submitBoat(request);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
