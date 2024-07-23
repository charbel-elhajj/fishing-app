import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/login/domain/entities/reset_password_response.dart';
import 'package:fish_mate/features/login/domain/repositories/login_repository.dart';

class RequestResetPassword extends UseCase<ResetPasswordResponse, String> {
  RequestResetPassword({required this.repository});

  final LoginRepository repository;

  @override
  Future<Either<Failure, ResetPasswordResponse>> call(String params) {
    return repository.requestResetPassword(params);
  }
}
