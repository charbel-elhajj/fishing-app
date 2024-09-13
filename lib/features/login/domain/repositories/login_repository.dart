import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_confirmation_response.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_response.dart';

abstract class LoginRepository {
  Future<Either<Failure, Null>> requestEmailLogin(String email, String password);

  Future<Either<Failure, ResetPasswordResponse>> requestResetPassword(String email);

  Future<Either<Failure, ResetPasswordConfirmationResponse>> sendResetPasswordConfirmation(
    String email,
    String token,
    String code,
  );

  Future<Either<Failure, Null>> changePassword(String token, String password);
}
