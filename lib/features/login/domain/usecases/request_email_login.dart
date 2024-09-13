import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/login/domain/entities/email_login_request.dart';
import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';

class RequestEmailLogin extends UseCase<Null, EmailLoginRequest> {
  RequestEmailLogin({required this.repository});

  final LoginRepository repository;

  @override
  Future<Either<Failure, Null>> call(EmailLoginRequest params) {
    return repository.requestEmailLogin(params.email, params.password);
  }
}
