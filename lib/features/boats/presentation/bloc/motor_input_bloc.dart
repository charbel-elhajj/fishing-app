import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'motor_input_event.dart';
part 'motor_input_state.dart';

class MotorInputBloc extends Bloc<MotorInputEvent, MotorInputState> {
  MotorInputBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<MotorSubmitted>(_onMotorSubmitted);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<MotorInputState> emit) {
    emit(MotorInputInitial(request: event.request));
  }

  FutureOr<void> _onMotorSubmitted(MotorSubmitted event, Emitter<MotorInputState> emit) {
    if (state is MotorInputInitial) {
      final currentState = state as MotorInputInitial;
      final isValid = event.formKey.currentState!.validate();

      if (isValid) {
        final request = currentState.request.copyWith(motor: event.motor);

        emit(MotorInputSuccess(request: request));
        emit(currentState);
      }
    }
  }
}
