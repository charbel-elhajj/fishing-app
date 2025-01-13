import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/entities/trip_type.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/publish/domain/usecases/fetch_fishing_types.dart';
import 'package:equatable/equatable.dart';

part 'fishing_type_selection_event.dart';
part 'fishing_type_selection_state.dart';

class FishingTypeSelectionBloc extends Bloc<FishingTypeSelectionEvent, FishingTypeSelectionState> {
  FishingTypeSelectionBloc({
    required this.fetchFishingTypes,
  }) : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<TypeValueChanged>(_onTypeValueChanged);
    on<SubmitChoice>(_onSubmitChoice);
  }

  final FetchFishingTypes fetchFishingTypes;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<FishingTypeSelectionState> emit) async {
    final result = await fetchFishingTypes(NoParams());

    result.fold(
      (l) => emit(LoadError()),
      (r) => emit(FishingTypeSelectionInitial(types: r, selectedTypes: [], request: event.request)),
    );
  }

  FutureOr<void> _onTypeValueChanged(TypeValueChanged event, Emitter<FishingTypeSelectionState> emit) {
    if (state is FishingTypeSelectionInitial) {
      final currentState = state as FishingTypeSelectionInitial;
      final selectedTypes = [...currentState.selectedTypes];
      event.value ? selectedTypes.add(event.tripType) : selectedTypes.remove(event.tripType);

      emit(
        FishingTypeSelectionInitial(
          request: currentState.request,
          types: currentState.types,
          selectedTypes: [...selectedTypes],
        ),
      );
    }
  }

  FutureOr<void> _onSubmitChoice(SubmitChoice event, Emitter<FishingTypeSelectionState> emit) {
    if (state is FishingTypeSelectionInitial) {
      final currentState = state as FishingTypeSelectionInitial;
      final selectedTypeIds = currentState.selectedTypes.map((t) => t.id).toList();
      final request = currentState.request.copyWith(fishingTypes: selectedTypeIds);
      if (selectedTypeIds.isNotEmpty) {
        emit(SelectionSuccess(request: request));
        emit(currentState);
      }
    }
  }
}
