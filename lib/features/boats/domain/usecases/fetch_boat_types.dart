import 'package:click_and_fish/core/entities/boat_type.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/boats/domain/repositories/boats_repository.dart';
import 'package:dartz/dartz.dart';

class FetchBoatTypes extends UseCase<List<BoatType>, NoParams> {
  FetchBoatTypes({required this.repository});

  final BoatsRepository repository;

  @override
  Future<Either<Failure, List<BoatType>>> call(NoParams params) {
    return repository.fetchBoatTypes();
  }
}
