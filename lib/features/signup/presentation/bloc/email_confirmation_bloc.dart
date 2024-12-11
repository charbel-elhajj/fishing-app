import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/usecases/send_email_confirmation.dart';
import 'package:equatable/equatable.dart';

part 'email_confirmation_event.dart';
part 'email_confirmation_state.dart';

class EmailConfirmationBloc extends Bloc<EmailConfirmationEvent, EmailConfirmationState> {
  EmailConfirmationBloc({
    required this.authenticationService,
    required this.sendEmailConfirmation,
  }) : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<ButtonPushed>(_onButtonPushed);
    on<ResendEmailPushed>(_onResendEmailPushed);
  }

  final AuthenticationService authenticationService;
  final SendEmailConfirmation sendEmailConfirmation;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<EmailConfirmationState> emit) {
    sendEmailConfirmation(NoParams());
    final email = authenticationService.email;

    emit(EmailConfirmationShowingForm(email: email));
  }

  FutureOr<void> _onButtonPushed(ButtonPushed event, Emitter<EmailConfirmationState> emit) async {
    await authenticationService.refreshToken();
    final isVerified = await authenticationService.isEmailVerified;

    if (isVerified) {
      emit(EmailConfirmed());
    }
  }

  FutureOr<void> _onResendEmailPushed(ResendEmailPushed event, Emitter<EmailConfirmationState> emit) async {
    final currentState = state as EmailConfirmationShowingForm;
    emit(Loading());

    final result = await sendEmailConfirmation(NoParams());

    result.fold(
      (l) => emit(currentState.copyWith(hasError: true, alreadySent: true)),
      (r) => emit(currentState.copyWith(alreadySent: true)),
    );
  }
}
