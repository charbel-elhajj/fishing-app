import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/entities/user_request.dart';
import 'package:click_and_fish/core/error/failures.dart';

abstract class SignupRepository {
  Future<Either<Failure, bool>> checkEmailExitance(String email);

  Future<Either<Failure, bool>> checkPhoneExitance(String phone);

  Future<Either<Failure, bool>> sendEmailConfirmation(String email, String code);

  Future<Either<Failure, bool>> sendPhoneConfirmation(String phone, String code);

  Future<Either<Failure, Null>> requestSignup(UserRequest request);

  Future<Either<Failure, Null>> saveToken(String token);
}
