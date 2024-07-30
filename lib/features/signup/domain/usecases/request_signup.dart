import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/entities/user_request.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/signup/domain/repositories/signup_repository.dart';

class RequestSignup extends UseCase<Null, UserRequest> {
  RequestSignup({required this.repository});

  final SignupRepository repository;

  @override
  Future<Either<Failure, Null>> call(UserRequest params) async {
    if (params.isComplete) {
      return await repository.requestSignup(params);
    }
    return Left(IncompleteSignupFormFailure());
  }
}
