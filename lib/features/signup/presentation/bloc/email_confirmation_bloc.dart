import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/features/signup/domain/entities/email_confirmation_request.dart';
import 'package:fish_mate/features/signup/domain/usecases/send_email_confirmation.dart';
import 'package:flutter/material.dart';

part 'email_confirmation_event.dart';
part 'email_confirmation_state.dart';

class EmailConfirmationBloc extends Bloc<EmailConfirmationEvent, EmailConfirmationState> {
  EmailConfirmationBloc({
    required this.sendEamilConfirmation,
  }) : super(EmailConfirmationLoading()) {
    on<EmailConfirmationSent>(_onEmailConfirmationSent);
    on<PageLoaded>(_onPageLoaded);
  }

  final SendEmailConfirmation sendEamilConfirmation;

  FutureOr<void> _onEmailConfirmationSent(
    EmailConfirmationSent event,
    Emitter<EmailConfirmationState> emit,
  ) async {
    if (state is EmailConfirmationFillingForm) {
      final currentState = state as EmailConfirmationFillingForm;
      final email = currentState.email;

      emit(EmailConfirmationLoading());

      if (event.formKey.currentState!.validate()) {
        final response = await sendEamilConfirmation(EmailConfirmationRequest(
          email: email,
          code: event.code,
        ));

        response.fold(
          (l) => emit(EmailConfirmationFailure(
            email: email,
            error: 'server',
          )),
          (r) => r
              ? emit(EmailConfirmationSuccess(email: email))
              : emit(EmailConfirmationFailure(
                  email: email,
                  error: 'incorrect',
                )),
        );
      } else {
        emit(EmailConfirmationFailure(
          email: email,
        ));
      }
    }
  }

  FutureOr<void> _onPageLoaded(
    PageLoaded event,
    Emitter<EmailConfirmationState> emit,
  ) {
    emit(EmailConfirmationFillingForm(email: event.email));
  }
}
