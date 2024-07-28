import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';

abstract class SignupRepository {
  Future<Either<Failure, bool>> checkEmailExitance(String email);

  Future<Either<Failure, bool>> checkPhoneExitance(String phone);

  Future<Either<Failure, bool>> sendEmailConfirmation(String email, String code);

  Future<Either<Failure, bool>> sendPhoneConfirmation(String phone, String code);
}
