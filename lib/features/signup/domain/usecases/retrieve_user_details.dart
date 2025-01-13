import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';
import 'package:dartz/dartz.dart';

class RetrieveUserDetails extends UseCase<UserDetails, NoParams> {
  RetrieveUserDetails({
    required this.repository,
  });

  final SignupRepository repository;

  @override
  Future<Either<Failure, UserDetails>> call(NoParams params) async {
    return repository.retrieveUserDetails();
  }
}
