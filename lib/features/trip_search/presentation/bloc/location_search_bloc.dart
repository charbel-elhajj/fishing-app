import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';
import 'package:click_and_fish/features/trip_search/domain/usecases/fetch_previous_search.dart';
import 'package:click_and_fish/features/trip_search/domain/usecases/search_location.dart';

part 'location_search_event.dart';
part 'location_search_state.dart';

class LocationSearchBloc extends Bloc<LocationSearchEvent, LocationSearchState> {
  LocationSearchBloc({
    required this.fetchPreviousSearch,
    required this.searchLocation,
  }) : super(LocationSearchLoading()) {
    on<LocationSearchStarted>(_onLocationSearchStarted);
    on<LocationSearchQuerySubmitted>(_onLocationSearchQuerySubmitted);
    on<LocationSearchSelected>(_onLocationSearchSelected);
  }

  final FetchPreviousSearch fetchPreviousSearch;
  final SearchLocation searchLocation;

  FutureOr<void> _onLocationSearchStarted(
    LocationSearchStarted event,
    Emitter<LocationSearchState> emit,
  ) async {
    emit(LocationSearchLoading());
    final result = await fetchPreviousSearch(NoParams());

    result.fold(
      (l) => emit(LocationSearchInProgress(locations: [], previousLocations: [])),
      (r) => emit(LocationSearchInProgress(locations: [], previousLocations: r)),
    );
  }

  FutureOr<void> _onLocationSearchQuerySubmitted(
    LocationSearchQuerySubmitted event,
    Emitter<LocationSearchState> emit,
  ) async {
    if (state is LocationSearchInProgress) {
      final currentState = state as LocationSearchInProgress;
      final previousLocations = currentState.previousLocations;
      if (event.query.isEmpty) {
        emit(LocationSearchInProgress(locations: [], previousLocations: previousLocations));
      } else {
        emit(LocationSearchLoading());
        final result = await searchLocation(event.query);

        result.fold(
          (l) => emit(LocationSearchInProgress(locations: [], previousLocations: previousLocations, hasError: true)),
          (r) => emit(LocationSearchInProgress(locations: r, previousLocations: previousLocations)),
        );
      }
    }
  }

  FutureOr<void> _onLocationSearchSelected(
    LocationSearchSelected event,
    Emitter<LocationSearchState> emit,
  ) {
    emit(LocationSearchSuccess(selectedLocation: event.location));
  }
}
