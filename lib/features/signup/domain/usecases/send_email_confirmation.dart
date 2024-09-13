import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/entities/email_confirmation_request.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class SendEmailConfirmation extends UseCase<bool, EmailConfirmationRequest> {
  SendEmailConfirmation({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, bool>> call(EmailConfirmationRequest params) {
    return repository.sendEmailConfirmation(params.email, params.code);
  }
}
