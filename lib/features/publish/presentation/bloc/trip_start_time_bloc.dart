import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:equatable/equatable.dart';

part 'trip_start_time_event.dart';
part 'trip_start_time_state.dart';

class TripStartTimeBloc extends Bloc<TripStartTimeEvent, TripStartTimeState> {
  TripStartTimeBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<TimeSelected>(_onTimeSelected);
    on<TimeChanged>(_onTimeChanged);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<TripStartTimeState> emit) {
    final now = DateTime.now();

    emit(
      TripStartTimeInitial(
        hour: now.hour,
        minute: now.minute,
        request: event.request,
        selectedDate: event.selectedDate,
      ),
    );
  }

  FutureOr<void> _onTimeSelected(TimeSelected event, Emitter<TripStartTimeState> emit) {
    if (state is TripStartTimeInitial) {
      final currentState = state as TripStartTimeInitial;
      final startTime = currentState.selectedDate.copyWith(hour: currentState.hour, minute: currentState.minute);
      final request = currentState.request.copyWith(startTime: startTime.millisecondsSinceEpoch);

      emit(
        TimeSelectionSuccess(
          hour: currentState.hour,
          minute: currentState.minute,
          selectedDate: currentState.selectedDate,
          request: request,
        ),
      );
      emit(currentState);
    }
  }

  FutureOr<void> _onTimeChanged(TimeChanged event, Emitter<TripStartTimeState> emit) {
    if (state is TripStartTimeInitial) {
      final currentState = state as TripStartTimeInitial;

      emit(currentState.copyWith(
        hour: event.hour,
        minute: event.minute,
      ));
    }
  }
}
