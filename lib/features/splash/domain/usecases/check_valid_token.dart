import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';

class CheckValidToken extends UseCase<Null, NoParams> {
  CheckValidToken({
    required this.authenticationService,
  });

  final AuthenticationService authenticationService;

  @override
  Future<Either<Failure, Null>> call(NoParams params) async {
    try {
      final token = await authenticationService.getValidAccessToken();

      if (token == null) {
        throw Exception();
      } else {
        return Right(null);
      }
    } on Exception catch (_) {
      return Left(AuthenticationFailure());
    }
  }
}
