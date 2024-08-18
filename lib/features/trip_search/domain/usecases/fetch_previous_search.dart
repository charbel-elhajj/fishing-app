import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/trip_search/domain/entities/location.dart';
import 'package:fish_mate/features/trip_search/domain/repositories/trip_search_repository.dart';

class FetchPreviousSearch extends UseCase<List<Location>, NoParams> {
  FetchPreviousSearch({required this.repository});

  final TripSearchRepository repository;

  @override
  Future<Either<Failure, List<Location>>> call(NoParams params) {
    return repository.fetchPreviousSearch();
  }
}
