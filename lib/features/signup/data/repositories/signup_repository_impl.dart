import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/models/user_request_model.dart';
import 'package:fish_mate/features/signup/data/data_sources/signup_local_data_source.dart';
import 'package:fish_mate/features/signup/data/data_sources/signup_remote_data_source.dart';
import 'package:fish_mate/features/signup/domain/repositories/signup_repository.dart';

class SignupRepositoryImpl implements SignupRepository {
  final SignupRemoteDataSource remoteDataSource;
  final SignupLocalDataSource localDataSource;

  SignupRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, bool>> checkEmailExitance(String email) async {
    try {
      final result = await remoteDataSource.checkEmailExitance(email);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> checkPhoneExitance(String phoneNumber) async {
    try {
      final result = await remoteDataSource.checkPhoneExitance(phoneNumber);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> sendEmailConfirmation(String email, String code) async {
    try {
      final result = await remoteDataSource.sendEmailConfirmation(email, code);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> sendPhoneConfirmation(String phone, String code) async {
    try {
      final result = await remoteDataSource.sendPhoneConfirmation(phone, code);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> requestSignup(UserRequestModel request) async {
    try {
      final token = await remoteDataSource.requestSignup(request);
      await localDataSource.updateToken(token);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
