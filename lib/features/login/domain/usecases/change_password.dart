import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/login/domain/entities/change_password_request.dart';
import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';

class ChangePassword extends UseCase<Null, ChangePasswordRequest> {
  ChangePassword({required this.repository});

  final LoginRepository repository;

  @override
  Future<Either<Failure, Null>> call(ChangePasswordRequest params) {
    return repository.changePassword(params.token, params.password);
  }
}
