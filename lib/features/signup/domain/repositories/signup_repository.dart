import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/features/signup/domain/entities/user.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/entities/user_request.dart';
import 'package:click_and_fish/core/error/failures.dart';

abstract class SignupRepository {
  Future<Either<Failure, bool>> checkPhoneExitance(String phone);

  Future<Either<Failure, bool>> sendPhoneConfirmation(String dialCode, String phone, String code);

  Future<Either<Failure, Null>> requestSignup(UserRequest request);

  Future<Either<Failure, User>> retrieveUser();

  Future<Either<Failure, UserDetails>> retrieveUserDetails();

  Future<Either<Failure, Null>> sendConfirmationSms(String dialCode, String phone);
}
