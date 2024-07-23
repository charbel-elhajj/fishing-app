import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/login/domain/entities/reset_password_confirmation_request.dart';
import 'package:fish_mate/features/login/domain/entities/reset_password_confirmation_response.dart';
import 'package:fish_mate/features/login/domain/repositories/login_repository.dart';

class SendResetPasswordConfirmation
    extends UseCase<ResetPasswordConfirmationResponse, ResetPasswordConfirmationRequest> {
  final LoginRepository repository;

  SendResetPasswordConfirmation({required this.repository});

  @override
  Future<Either<Failure, ResetPasswordConfirmationResponse>> call(ResetPasswordConfirmationRequest params) {
    return repository.sendResetPasswordConfirmation(params.email, params.token, params.code);
  }
}
