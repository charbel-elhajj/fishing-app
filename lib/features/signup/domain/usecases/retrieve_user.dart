import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/entities/user.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';
import 'package:dartz/dartz.dart';

class RetrieveUser extends UseCase<User, NoParams> {
  RetrieveUser({
    required this.repository,
  });

  final SignupRepository repository;

  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return repository.retrieveUser();
  }
}
