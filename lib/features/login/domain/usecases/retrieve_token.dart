import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class RetrieveLoginToken extends UseCase<Null, NoParams> {
  RetrieveLoginToken({
    required this.repository,
    required this.authenticationService,
  });

  final LoginRepository repository;
  final AuthenticationService authenticationService;

  @override
  Future<Either<Failure, Null>> call(NoParams params) async {
    try {
      final token = await authenticationService.redirectToLogIn();

      if (token == null) {
        return Left(AthenticationFailure());
      }

      return repository.saveToken(token);
    } on Exception catch (_) {
      return Left(AthenticationFailure());
    }
  }
}
