import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/signup/domain/repositories/signup_repository.dart';

class CheckPhoneExists extends UseCase<bool, String> {
  CheckPhoneExists({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, bool>> call(String params) {
    return repository.checkPhoneExitance(params);
  }
}
