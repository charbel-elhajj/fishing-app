import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/boat_type.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/domain/usecases/fetch_boat_types.dart';
import 'package:equatable/equatable.dart';

part 'boat_type_selection_event.dart';
part 'boat_type_selection_state.dart';

class BoatTypeSelectionBloc extends Bloc<BoatTypeSelectionEvent, BoatTypeSelectionState> {
  BoatTypeSelectionBloc({
    required this.fetchBoatTypes,
  }) : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<BoatTypeSelected>(_onBoatTypeSelected);
  }

  final FetchBoatTypes fetchBoatTypes;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BoatTypeSelectionState> emit) async {
    emit(Loading());

    final result = await fetchBoatTypes(NoParams());

    result.fold(
      (l) => emit(BoatTypeLoadError()),
      (r) => emit(BoatTypeSelectionChoosing(types: r)),
    );
  }

  FutureOr<void> _onBoatTypeSelected(BoatTypeSelected event, Emitter<BoatTypeSelectionState> emit) {
    final request = BoatFormRequest(typeId: event.value.id);
    final currentState = state;
    emit(BoatTypeSelectionSuccess(request: request));
    emit(currentState);
  }
}
