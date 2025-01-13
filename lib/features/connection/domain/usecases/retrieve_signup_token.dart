import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class RetrieveSignupToken extends UseCase<Null, NoParams> {
  RetrieveSignupToken({
    required this.authenticationService,
  });

  final AuthenticationService authenticationService;

  @override
  Future<Either<Failure, Null>> call(NoParams params) async {
    try {
      final token = await authenticationService.redirectToSignUp();

      if (token == null) {
        return Left(AuthenticationFailure());
      }

      return Right(null);
    } on Exception catch (_) {
      return Left(AuthenticationFailure());
    }
  }
}
