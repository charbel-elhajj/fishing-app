import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/features/login/data/data_sources/login_remote_data_source.dart';
import 'package:fish_mate/features/login/data/models/email_login_response_model.dart';
import 'package:fish_mate/features/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;

  LoginRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, EmailLoginResponseModel>> requestEmailLogin(String email, String password) async {
    try {
      final result = await remoteDataSource.requestEmailLogin(email, password);
      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> requestResetPassword(String email) async {
    try {
      final result = await remoteDataSource.requestResetPassword(email);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
