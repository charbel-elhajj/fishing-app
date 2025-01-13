import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/entities/user_request.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class RequestSignup extends UseCase<UserDetails, UserRequest> {
  RequestSignup({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, UserDetails>> call(UserRequest params) async {
    if (params.isComplete) {
      final result = await repository.requestSignup(params);

      return result;
    }
    return Left(IncompleteSignupFormFailure());
  }
}
