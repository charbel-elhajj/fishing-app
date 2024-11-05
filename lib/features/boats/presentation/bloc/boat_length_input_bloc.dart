import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/measure_request.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'boat_length_input_event.dart';
part 'boat_length_input_state.dart';

class BoatLengthInputBloc extends Bloc<BoatLengthInputEvent, BoatLengthInputState> {
  BoatLengthInputBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<BoatLengthSubmitted>(_onBoatLengthSubmitted);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BoatLengthInputState> emit) {
    emit(BoatLengthInputInitial(request: event.request));
  }

  FutureOr<void> _onBoatLengthSubmitted(BoatLengthSubmitted event, Emitter<BoatLengthInputState> emit) {
    if (state is BoatLengthInputInitial) {
      final currentState = state as BoatLengthInputInitial;
      final isValid = event.formKey.currentState!.validate();

      if (isValid) {
        final length = double.tryParse(event.length);
        if (length != null) {
          final measure = MeasureRequest(value: length, unit: 'cm');
          final request = currentState.request.copyWith(length: measure);

          emit(BoatLengthInputSuccess(request: request));
          emit(currentState);
        }
      }
    }
  }
}
