import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';
import 'package:click_and_fish/features/trip_search/domain/repositories/trip_search_repository.dart';

class FetchPreviousSearch extends UseCase<List<Location>, NoParams> {
  FetchPreviousSearch({required this.repository});

  final TripSearchRepository repository;

  @override
  Future<Either<Failure, List<Location>>> call(NoParams params) {
    return repository.fetchPreviousSearch();
  }
}
