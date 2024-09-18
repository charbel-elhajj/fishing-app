import 'package:click_and_fish/core/models/user_request_model.dart';
import 'package:click_and_fish/core/utils/enums.dart';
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
      await remoteDataSource.requestSignup(request);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, UserModel>> retrieveUser() async {
    try {
      return Right(
        UserModel(
          firstName: 'firstName',
          lastName: 'lastName',
          email: 'email',
          birthDate: 0,
          gender: Genders.male,
          phone: 'phone',
          hasVerifiedEmail: false,
          country: 'FR',
          language: 'fr',
        ),
      );
      // final response = await remoteDataSource.retrieveUser();

      // return Right(response);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
