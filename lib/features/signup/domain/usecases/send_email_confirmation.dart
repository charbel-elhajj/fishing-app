import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class SendEmailConfirmation extends UseCase<Null, NoParams> {
  SendEmailConfirmation({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, Null>> call(NoParams params) async {
    return repository.sendEmailConfirmation();
  }
}
