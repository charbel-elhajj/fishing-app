import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/login/data/data_sources/login_local_data_source.dart';
import 'package:click_and_fish/features/login/data/data_sources/login_remote_data_source.dart';
import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';
import 'package:dartz/dartz.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;
  final LoginLocalDataSource localDataSource;

  LoginRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Null>> saveToken(String token) async {
    remoteDataSource.saveToken(token);
    localDataSource.updateToken(token);
    return Right(null);
  }
}
