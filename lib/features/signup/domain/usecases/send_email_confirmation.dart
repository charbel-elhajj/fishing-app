import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/signup/domain/entities/email_confirmation_request.dart';
import 'package:fish_mate/features/signup/domain/repositories/signup_repository.dart';

class SendEmailConfirmation extends UseCase<bool, EmailConfirmationRequest> {
  SendEmailConfirmation({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, bool>> call(EmailConfirmationRequest params) {
    return repository.sendEmailConfirmation(params.email, params.code);
  }
}
