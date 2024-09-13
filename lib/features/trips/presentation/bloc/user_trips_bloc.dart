import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/entities/trip.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/trips/domain/usecases/fetch_trips.dart';

part 'user_trips_event.dart';
part 'user_trips_state.dart';

class UserTripsBloc extends Bloc<UserTripsEvent, UserTripsState> {
  UserTripsBloc({required this.fetchTrips}) : super(UserTripsLoading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final FetchTrips fetchTrips;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<UserTripsState> emit) async {
    emit(UserTripsLoading());

    final result = await fetchTrips(NoParams());
    result.fold(
      (l) => emit(UserTripsFailure()),
      (r) => emit(UserTripsSuccess(trips: r)),
    );
  }
}
