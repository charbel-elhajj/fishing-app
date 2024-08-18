import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:fish_mate/features/profile/domain/entities/profile.dart';
import 'package:fish_mate/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Profile>> fetchProfile() async {
    try {
      final result = await remoteDataSource.fetchProfile();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
