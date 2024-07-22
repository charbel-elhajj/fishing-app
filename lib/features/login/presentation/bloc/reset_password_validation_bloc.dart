import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'reset_password_validation_event.dart';
part 'reset_password_validation_state.dart';

class ResetPasswordValidationBloc extends Bloc<ResetPasswordValidationEvent, ResetPasswordValidationState> {
  ResetPasswordValidationBloc() : super(ResetPasswordValidationInitial()) {
    on<ResetPasswordValidationRequested>(_onResetPasswordValidationRequested);
  }

  FutureOr<void> _onResetPasswordValidationRequested(
    ResetPasswordValidationRequested event,
    Emitter<ResetPasswordValidationState> emit,
  ) async {
    emit(ResetPasswordValidationLoading());

    if (event.formKey.currentState!.validate()) {
      // final request = ResetPasswordValidationRequest(email: event.email, password: event.password);
      // final response = await requestResetPasswordValidation(request);

      // response.fold(
      //   (l) => emit(const ResetPasswordValidationFailure(error: 'unknown')),
      //   (r) => emit(ResetPasswordValidationSuccess()),
      // );
    } else {
      emit(const ResetPasswordValidationFailure());
    }
  }
}
