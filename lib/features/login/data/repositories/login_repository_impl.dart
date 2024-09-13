import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/login/data/data_sources/login_local_data_source.dart';
import 'package:click_and_fish/features/login/data/data_sources/login_remote_data_source.dart';
import 'package:click_and_fish/features/login/data/models/reset_password_confirmation_response_model.dart';
import 'package:click_and_fish/features/login/data/models/reset_password_response_model.dart';
import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;
  final LoginLocalDataSource localDataSource;

  LoginRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Null>> requestEmailLogin(String email, String password) async {
    try {
      final token = await remoteDataSource.requestEmailLogin(email, password);
      await localDataSource.updateToken(token);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, ResetPasswordResponseModel>> requestResetPassword(String email) async {
    try {
      final result = await remoteDataSource.requestResetPassword(email);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, ResetPasswordConfirmationResponseModel>> sendResetPasswordConfirmation(
    String email,
    String token,
    String code,
  ) async {
    try {
      final result = await remoteDataSource.sendResetPasswordConfirmation(email, token, code);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> changePassword(String token, String password) async {
    try {
      await remoteDataSource.changePassword(token, password);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
