import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/login/domain/entities/email_login_request.dart';
import 'package:fish_mate/features/login/domain/repositories/login_repository.dart';

class RequestEmailLogin extends UseCase<Null, EmailLoginRequest> {
  RequestEmailLogin({required this.repository});

  final LoginRepository repository;

  @override
  Future<Either<Failure, Null>> call(EmailLoginRequest params) {
    return repository.requestEmailLogin(params.email, params.password);
  }
}
