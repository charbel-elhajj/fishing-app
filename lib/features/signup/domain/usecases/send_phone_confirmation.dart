import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/entities/phone_confirmation_request.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class SendPhoneConfirmation extends UseCase<Null, PhoneConfirmationRequest> {
  SendPhoneConfirmation({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, Null>> call(PhoneConfirmationRequest params) {
    return repository.sendPhoneConfirmation(params.dialCode, params.phone, params.code);
  }
}
