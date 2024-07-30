import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/signup/domain/entities/phone_confirmation_request.dart';
import 'package:fish_mate/features/signup/domain/repositories/signup_repository.dart';

class SendPhoneConfirmation extends UseCase<bool, PhoneConfirmationRequest> {
  SendPhoneConfirmation({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, bool>> call(PhoneConfirmationRequest params) {
    return repository.sendPhoneConfirmation(params.phone, params.code);
  }
}
