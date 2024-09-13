import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/features/login/domain/entities/change_password_request.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_confirmation_response.dart';
import 'package:click_and_fish/features/login/domain/usecases/change_password.dart';
import 'package:flutter/material.dart';

part 'reset_password_validation_event.dart';
part 'reset_password_validation_state.dart';

class ResetPasswordValidationBloc extends Bloc<ResetPasswordValidationEvent, ResetPasswordValidationState> {
  ResetPasswordValidationBloc({required this.changePassword}) : super(ResetPasswordValidationLoading()) {
    on<ResetPasswordValidationRequested>(_onResetPasswordValidationRequested);
    on<PageLoaded>(_onPageLoaded);
  }

  final ChangePassword changePassword;

  FutureOr<void> _onResetPasswordValidationRequested(
    ResetPasswordValidationRequested event,
    Emitter<ResetPasswordValidationState> emit,
  ) async {
    if (state is ResetPasswordValidationFillingForm) {
      final response = (state as ResetPasswordValidationFillingForm).response;
      emit(ResetPasswordValidationLoading());

      if (event.formKey.currentState!.validate()) {
        final request = ChangePasswordRequest(password: event.password, token: response.token);
        final result = await changePassword(request);

        result.fold(
          (l) => emit(ResetPasswordValidationFailure(response: response, error: 'unknown')),
          (r) => emit(ResetPasswordValidationSuccess()),
        );
      } else {
        emit(ResetPasswordValidationFailure(response: response));
      }
    }
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<ResetPasswordValidationState> emit) {
    emit(ResetPasswordValidationFillingForm(response: event.response));
  }
}
