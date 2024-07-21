import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/features/login/domain/entities/reset_password_confirmation_request.dart';
import 'package:fish_mate/features/login/domain/entities/reset_password_response.dart';
import 'package:fish_mate/features/login/domain/usecases/send_reset_password_confirmation.dart';
import 'package:flutter/material.dart';

part 'reset_password_confirmation_event.dart';
part 'reset_password_confirmation_state.dart';

class ResetPasswordConfirmationBloc extends Bloc<ResetPasswordConfirmationEvent, ResetPasswordConfirmationState> {
  ResetPasswordConfirmationBloc({
    required this.sendResetPasswordConfirmation,
  }) : super(ResetPasswordConfirmationLoading()) {
    on<ResetPasswordConfirmationSent>(_onResetPasswordConfirmationSent);
    on<PageLoaded>(_onPageLoaded);
  }

  final SendResetPasswordConfirmation sendResetPasswordConfirmation;

  FutureOr<void> _onResetPasswordConfirmationSent(
    ResetPasswordConfirmationSent event,
    Emitter<ResetPasswordConfirmationState> emit,
  ) async {
    if (state is ResetPasswordConfirmationFillingForm) {
      final confirmationData = (state as ResetPasswordConfirmationFillingForm).response;

      emit(ResetPasswordConfirmationLoading());

      if (event.formKey.currentState!.validate()) {
        final response = await sendResetPasswordConfirmation(ResetPasswordConfirmationRequest(
          email: confirmationData.email,
          token: confirmationData.token,
          code: event.code,
        ));

        response.fold(
          (l) => emit(ResetPasswordConfirmationFailure(response: confirmationData, error: 'server')),
          (r) => emit(ResetPasswordConfirmationSuccess()),
        );
      } else {
        emit(ResetPasswordConfirmationFailure(response: confirmationData));
      }
    }
  }

  FutureOr<void> _onPageLoaded(
    PageLoaded event,
    Emitter<ResetPasswordConfirmationState> emit,
  ) {
    emit(ResetPasswordConfirmationFillingForm(response: event.response));
  }
}
