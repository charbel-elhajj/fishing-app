import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/entities/user_request.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class RequestSignup extends UseCase<Null, UserRequest> {
  RequestSignup({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, Null>> call(UserRequest params) async {
    print(params);
    print(params.isComplete);
    if (params.isComplete) {
      return await repository.requestSignup(params);
    }
    return Left(IncompleteSignupFormFailure());
  }
}
