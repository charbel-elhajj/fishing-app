import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class RetrieveAccessToken extends UseCase<Null, String> {
  RetrieveAccessToken({
    required this.authenticationService,
  });

  final AuthenticationService authenticationService;

  @override
  Future<Either<Failure, Null>> call(String params) async {
    try {
      final token = await authenticationService.retrieveToken(params);

      if (token == null) {
        return Left(AthenticationFailure());
      }

      return Right(null);
    } on Exception catch (_) {
      return Left(AthenticationFailure());
    }
  }
}
