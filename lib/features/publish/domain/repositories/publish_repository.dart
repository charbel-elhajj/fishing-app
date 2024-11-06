import 'package:click_and_fish/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class PublishRepository {
  Future<Either<Failure, Null>> markOptionalInformation();

  Future<Either<Failure, bool>> checkOptionalInformation();
}
