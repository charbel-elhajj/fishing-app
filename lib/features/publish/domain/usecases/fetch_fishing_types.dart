import 'package:click_and_fish/core/entities/trip_type.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class FetchFishingTypes extends UseCase<List<TripType>, NoParams> {
  FetchFishingTypes({required this.repository});

  final PublishRepository repository;

  @override
  Future<Either<Failure, List<TripType>>> call(NoParams params) async {
    return repository.fetchFishingTypes();
  }
}
