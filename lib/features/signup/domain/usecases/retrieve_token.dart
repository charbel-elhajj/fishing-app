import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/services/authentication_service.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/signup/domain/repositories/signup_repository.dart';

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
      final token = await authenticationService.redirectToSignUp();

      if (token == null) {
        return Left(AthenticationFailure());
      }

      return repository.saveToken(token);
    } on Exception catch (_) {
      return Left(AthenticationFailure());
    }
  }
}
