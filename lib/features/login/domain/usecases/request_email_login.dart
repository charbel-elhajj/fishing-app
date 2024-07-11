import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/login/domain/entities/email_login_request.dart';
import 'package:fish_mate/features/login/domain/repositories/login_repository.dart';

class RequestEmailLogin extends UseCase<bool, EmailLoginRequest> {
  RequestEmailLogin({required this.repository});

  final LoginRepository repository;

  @override
  Future<Either<Failure, bool>> call(EmailLoginRequest params) async {
    final result = await repository.requestEmailLogin(params.email, params.password);

    if (result.isLeft()) {
      return Left((result as Left).value);
    } else {
      return const Right(true);
    }
  }
}
