import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/country_selection/domain/usecases/detect_country.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'country_selection_event.dart';
part 'country_selection_state.dart';

class CountrySelectionBloc extends Bloc<CountrySelectionEvent, CountrySelectionState> {
  CountrySelectionBloc({required this.detectCountry}) : super(const CountrySelectionLoading()) {
    on<CountrySelectionStarted>(_onCountrySelectionInProgress);
    on<SelectCountry>(_onSelectCountry);
    on<SubmitCountry>(_onSubmitCountry);
  }

  final DetectCountry detectCountry;

  FutureOr<void> _onCountrySelectionInProgress(
    CountrySelectionStarted event,
    Emitter<CountrySelectionState> emit,
  ) async {
    emit(const CountrySelectionLoading());

    final result = await detectCountry(NoParams());

    result.fold(
      (l) => emit(const CountrySelectorDisplayed()),
      (r) => emit(CountrySelectionLocationFetched(r)),
    );
  }

  FutureOr<void> _onSelectCountry(SelectCountry event, Emitter<CountrySelectionState> emit) {
    emit(CountrySelectorDisplayed(selectedCountry: event.country));
  }

  FutureOr<void> _onSubmitCountry(SubmitCountry event, Emitter<CountrySelectionState> emit) {
    emit(CountrySelectionLocationFetched(event.country));
  }
}
