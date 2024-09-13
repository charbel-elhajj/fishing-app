import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class CheckPhoneExists extends UseCase<bool, String> {
  CheckPhoneExists({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, bool>> call(String params) {
    return repository.checkPhoneExitance(params);
  }
}
