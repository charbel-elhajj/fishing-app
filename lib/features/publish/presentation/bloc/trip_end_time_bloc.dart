import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:equatable/equatable.dart';

part 'trip_end_time_event.dart';
part 'trip_end_time_state.dart';

class TripEndTimeBloc extends Bloc<TripEndTimeEvent, TripEndTimeState> {
  TripEndTimeBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<TimeSelected>(_onTimeSelected);
    on<TimeChanged>(_onTimeChanged);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<TripEndTimeState> emit) {
    emit(
      TripEndTimeInitial(
        hour: event.startHour,
        minute: event.startMinute,
        request: event.request,
        selectedDate: event.selectedDate,
      ),
    );
  }

  FutureOr<void> _onTimeSelected(TimeSelected event, Emitter<TripEndTimeState> emit) {
    if (state is TripEndTimeInitial) {
      final currentState = state as TripEndTimeInitial;
      final endTime = currentState.selectedDate
          .copyWith(hour: currentState.hour, minute: currentState.minute)
          .millisecondsSinceEpoch;
      if (endTime <= currentState.request.startTime!) {
        emit(TimeSelectionError());
        emit(currentState);
      } else {
        final request = currentState.request.copyWith(endTime: endTime);

        emit(
          TimeSelectionSuccess(
            request: request,
          ),
        );
        emit(currentState);
      }
    }
  }

  FutureOr<void> _onTimeChanged(TimeChanged event, Emitter<TripEndTimeState> emit) {
    if (state is TripEndTimeInitial) {
      final currentState = state as TripEndTimeInitial;
      emit(
        currentState.copyWith(
          hour: event.hour,
          minute: event.minute,
        ),
      );
    }
  }
}
