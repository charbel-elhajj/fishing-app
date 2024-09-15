import 'package:click_and_fish/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class LoginRepository {
  Future<Either<Failure, Null>> saveToken(String token);
}
