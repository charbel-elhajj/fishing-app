import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/cubits/settings_cubit.dart';
import 'package:fish_mate/features/trip_search/domain/entities/location.dart';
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

  Locale get locale => settingsCubit.state.locale;
}
