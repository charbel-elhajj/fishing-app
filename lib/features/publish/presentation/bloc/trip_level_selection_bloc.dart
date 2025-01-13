import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:equatable/equatable.dart';

part 'trip_level_selection_event.dart';
part 'trip_level_selection_state.dart';

class TripLevelSelectionBloc extends Bloc<TripLevelSelectionEvent, TripLevelSelectionState> {
  TripLevelSelectionBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<SubmitChoice>(_onSubmitChoice);
    on<LevelValueChanged>(_onLevelValueChanged);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<TripLevelSelectionState> emit) {
    emit(TripLevelSelectionInitial(
      selectedLevels: [
        Levels.beginner,
        Levels.intermediate,
        Levels.advanced,
      ],
      request: event.request,
    ));
  }

  FutureOr<void> _onSubmitChoice(SubmitChoice event, Emitter<TripLevelSelectionState> emit) {
    if (state is TripLevelSelectionInitial) {
      final currentState = state as TripLevelSelectionInitial;
      if (currentState.selectedLevels.isNotEmpty) {
        final request = currentState.request.copyWith(acceptedLevels: currentState.selectedLevels);
        emit(LevelSelectionSuccess(request: request));
        emit(currentState);
      }
    }
  }

  FutureOr<void> _onLevelValueChanged(LevelValueChanged event, Emitter<TripLevelSelectionState> emit) {
    if (state is TripLevelSelectionInitial) {
      final currentState = state as TripLevelSelectionInitial;
      final selectedLevels = [...currentState.selectedLevels];
      event.value ? selectedLevels.add(event.level) : selectedLevels.remove(event.level);

      emit(
        TripLevelSelectionInitial(
          request: currentState.request,
          selectedLevels: [...selectedLevels],
        ),
      );
    }
  }
}
