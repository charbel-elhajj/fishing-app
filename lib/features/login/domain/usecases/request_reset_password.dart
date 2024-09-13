import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_response.dart';
import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';

class RequestResetPassword extends UseCase<ResetPasswordResponse, String> {
  RequestResetPassword({required this.repository});

  final LoginRepository repository;

  @override
  Future<Either<Failure, ResetPasswordResponse>> call(String params) {
    return repository.requestResetPassword(params);
  }
}
