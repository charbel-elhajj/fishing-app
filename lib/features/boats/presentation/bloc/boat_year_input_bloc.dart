import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'boat_year_input_event.dart';
part 'boat_year_input_state.dart';

class BoatYearInputBloc extends Bloc<BoatYearInputEvent, BoatYearInputState> {
  BoatYearInputBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<BoatYearSubmitted>(_onBoatYearSubmitted);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BoatYearInputState> emit) {
    emit(BoatYearInputInitial(request: event.request));
  }

  FutureOr<void> _onBoatYearSubmitted(BoatYearSubmitted event, Emitter<BoatYearInputState> emit) {
    if (state is BoatYearInputInitial) {
      final currentState = state as BoatYearInputInitial;
      final isValid = event.formKey.currentState!.validate();

      if (isValid) {
        final year = int.tryParse(event.year);
        if (year != null) {
          final request = currentState.request.copyWith(constructionYear: year);

          emit(BoatYearInputSuccess(request: request));
          emit(currentState);
        }
      }
    }
  }
}
