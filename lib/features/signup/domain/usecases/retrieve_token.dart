import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';

class RetrieveToken extends UseCase<Null, NoParams> {
  RetrieveToken({
    required this.repository,
    required this.authenticationService,
  });

  final SignupRepository repository;
  final AuthenticationService authenticationService;

  @override
  Future<Either<Failure, Null>> call(NoParams params) async {
    try {
      authenticationService.redirectToSignUp();

      return Right(null);
    } on Exception catch (_) {
      return Left(AthenticationFailure());
    }
  }
}
