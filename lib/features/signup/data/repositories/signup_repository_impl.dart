import 'package:click_and_fish/core/models/user_details_model.dart';
import 'package:click_and_fish/core/models/user_request_model.dart';
import 'package:click_and_fish/features/signup/data/models/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/signup/data/data_sources/signup_local_data_source.dart';
import 'package:click_and_fish/features/signup/data/data_sources/signup_remote_data_source.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class SignupRepositoryImpl implements SignupRepository {
  final SignupRemoteDataSource remoteDataSource;
  final SignupLocalDataSource localDataSource;

  SignupRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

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
  Future<Either<Failure, bool>> sendPhoneConfirmation(String dialCode, String phone, String code) async {
    try {
      final result = await remoteDataSource.sendPhoneConfirmation(dialCode, phone, code);

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> requestSignup(UserRequestModel request) async {
    try {
      await remoteDataSource.requestSignup(request);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, UserModel>> retrieveUser() async {
    try {
      final response = await remoteDataSource.retrieveUser();

      return Right(response);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, UserDetailsModel>> retrieveUserDetails() async {
    try {
      final response = await remoteDataSource.retrieveUserDetails();

      return Right(response);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> sendConfirmationSms(String dialCode, String phone) async {
    try {
      await remoteDataSource.sendConfirmationSms(dialCode, phone);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
