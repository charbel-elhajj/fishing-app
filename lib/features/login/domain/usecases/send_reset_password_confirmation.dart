import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_confirmation_request.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_confirmation_response.dart';
import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';

class SendResetPasswordConfirmation
    extends UseCase<ResetPasswordConfirmationResponse, ResetPasswordConfirmationRequest> {
  final LoginRepository repository;

  SendResetPasswordConfirmation({required this.repository});

  @override
  Future<Either<Failure, ResetPasswordConfirmationResponse>> call(ResetPasswordConfirmationRequest params) {
    return repository.sendResetPasswordConfirmation(params.email, params.token, params.code);
  }
}
