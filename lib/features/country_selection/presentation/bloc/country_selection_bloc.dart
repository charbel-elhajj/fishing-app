import 'dart:async';

import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/country_selection/domain/usecases/detect_country.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'country_selection_event.dart';
part 'country_selection_state.dart';

class CountrySelectionBloc extends Bloc<CountrySelectionEvent, CountrySelectionState> {
  CountrySelectionBloc({
    required this.detectCountry,
    required this.settingsCubit,
  }) : super(const CountrySelectionLoading()) {
    on<CountrySelectionStarted>(_onCountrySelectionInProgress);
    on<SelectCountry>(_onSelectCountry);
    on<SubmitCountry>(_onSubmitCountry);
  }

  final DetectCountry detectCountry;
  final SettingsCubit settingsCubit;

  FutureOr<void> _onCountrySelectionInProgress(
    CountrySelectionStarted event,
    Emitter<CountrySelectionState> emit,
  ) async {
    emit(const CountrySelectionLoading());

    final result = await detectCountry(NoParams());

    result.fold(
      (l) => emit(const CountrySelectorDisplayed()),
      (r) {
        settingsCubit.updateSettings(settingsCubit.state.copyWith(selectedCountry: r));
        emit(CountrySelectionLocationFetched(r));
      },
    );
  }

  FutureOr<void> _onSelectCountry(SelectCountry event, Emitter<CountrySelectionState> emit) {
    emit(CountrySelectorDisplayed(selectedCountry: event.country));
  }

  FutureOr<void> _onSubmitCountry(SubmitCountry event, Emitter<CountrySelectionState> emit) {
    settingsCubit.updateSettings(settingsCubit.state.copyWith(selectedCountry: event.country));
    emit(CountrySelectionLocationFetched(event.country));
  }
}
