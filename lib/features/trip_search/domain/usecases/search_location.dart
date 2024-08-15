import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/trip_search/domain/entities/location.dart';
import 'package:fish_mate/features/trip_search/domain/repositories/trip_search_repository.dart';

class SearchLocation extends UseCase<List<Location>, String> {
  SearchLocation({required this.repository});

  final TripSearchRepository repository;

  @override
  Future<Either<Failure, List<Location>>> call(String params) {
    return repository.searchLocation(params);
  }
}
