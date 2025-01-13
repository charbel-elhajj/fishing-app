import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/address_prediction.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/features/publish/domain/usecases/search_address.dart';
import 'package:equatable/equatable.dart';

part 'trip_address_event.dart';
part 'trip_address_state.dart';

class TripAddressBloc extends Bloc<TripAddressEvent, TripAddressState> {
  TripAddressBloc({
    required this.searchAddress,
  }) : super(Loading()) {
    on<SearchRequested>(_onSearchRequested);
    on<AddressSelected>(_onAddressSelected);
    on<PageLoaded>(_onPageLoaded);
  }

  final SearchAddress searchAddress;

  FutureOr<void> _onSearchRequested(SearchRequested event, Emitter<TripAddressState> emit) async {
    if (state is ShowingSearchResults) {
      final currentState = state as ShowingSearchResults;
      emit(Loading());

      final result = await searchAddress(event.query);

      result.fold(
        (l) => emit(currentState),
        (r) => emit(ShowingSearchResults(addresses: r, request: currentState.request)),
      );
    }
  }

  FutureOr<void> _onAddressSelected(AddressSelected event, Emitter<TripAddressState> emit) {
    if (state is ShowingSearchResults) {
      final currentState = state as ShowingSearchResults;
      final request = currentState.request.copyWith(placeId: event.address.placeId);

      emit(AddressSelectionSuccess(request: request));
      emit(currentState);
    }
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<TripAddressState> emit) {
    emit(ShowingSearchResults(addresses: [], request: event.request));
  }
}
