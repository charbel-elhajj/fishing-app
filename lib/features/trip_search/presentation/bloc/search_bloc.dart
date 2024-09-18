import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/trip_search_request.dart';
import 'package:flutter/material.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc({
    required this.settingsCubit,
  }) : super(SearchFillingForm()) {
    on<PeopleSelected>(_onPeopleSelected);
    on<ChildrenSelected>(_onChildrenSelected);
    on<DateSelected>(_onDateSelected);
    on<LocationSelected>(_onLocationSelected);
    on<SearchSubmitted>(_onSearchSubmitted);
  }

  final SettingsCubit settingsCubit;

  FutureOr<void> _onPeopleSelected(PeopleSelected event, Emitter<SearchState> emit) {
    if (state is SearchFillingForm) {
      final currentState = state as SearchFillingForm;
      emit(currentState.copyWith(people: event.value));
    }
  }

  FutureOr<void> _onChildrenSelected(ChildrenSelected event, Emitter<SearchState> emit) {
    if (state is SearchFillingForm) {
      final currentState = state as SearchFillingForm;
      emit(currentState.copyWith(children: event.value));
    }
  }

  FutureOr<void> _onDateSelected(DateSelected event, Emitter<SearchState> emit) {
    if (state is SearchFillingForm) {
      final currentState = state as SearchFillingForm;
      emit(currentState.copyWith(date: event.value));
    }
  }

  FutureOr<void> _onLocationSelected(LocationSelected event, Emitter<SearchState> emit) {
    if (state is SearchFillingForm) {
      final currentState = state as SearchFillingForm;
      emit(currentState.copyWith(location: event.value));
    }
  }

  FutureOr<void> _onSearchSubmitted(SearchSubmitted event, Emitter<SearchState> emit) async {
    if (state is SearchFillingForm) {
      final currentState = state as SearchFillingForm;
      emit(SearchSubmitSuccess(
        people: currentState.people,
        children: currentState.children,
        date: currentState.date,
        location: currentState.location,
      ));
      emit(currentState);
    }
  }

  Locale get locale => settingsCubit.state.locale;
}
