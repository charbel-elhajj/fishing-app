import 'package:click_and_fish/core/entities/boat_request.dart';
import 'package:click_and_fish/core/entities/boat_type.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class BoatsRepository {
  Future<Either<Failure, List<BoatType>>> fetchBoatTypes();

  Future<Either<Failure, Null>> submitBoat(BoatRequest request);
}
