import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/core/entities/trip.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/trip_search_request.dart';
import 'package:click_and_fish/features/trip_search/domain/repositories/trip_search_repository.dart';

class SearchTrip extends UseCase<List<Trip>, TripSearchRequest> {
  SearchTrip({required this.repository});

  final TripSearchRepository repository;

  @override
  Future<Either<Failure, List<Trip>>> call(TripSearchRequest params) {
    return repository.searchTrip(params.location, params.date, params.people, params.children);
  }
}
