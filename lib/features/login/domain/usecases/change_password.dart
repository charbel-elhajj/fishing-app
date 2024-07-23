import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/login/domain/entities/change_password_request.dart';
import 'package:fish_mate/features/login/domain/repositories/login_repository.dart';

class ChangePassword extends UseCase<Null, ChangePasswordRequest> {
  ChangePassword({required this.repository});

  final LoginRepository repository;

  @override
  Future<Either<Failure, Null>> call(ChangePasswordRequest params) {
    return repository.changePassword(params.token, params.password);
  }
}
