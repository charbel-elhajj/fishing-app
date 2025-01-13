import 'package:click_and_fish/features/signup/domain/entities/phone.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class SendConfirmationSms extends UseCase<Null, Phone> {
  SendConfirmationSms({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, Null>> call(Phone params) {
    return repository.sendConfirmationSms(params.dialCode, params.phone);
  }
}
