import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:equatable/equatable.dart';

part 'email_confirmation_event.dart';
part 'email_confirmation_state.dart';

class EmailConfirmationBloc extends Bloc<EmailConfirmationEvent, EmailConfirmationState> {
  EmailConfirmationBloc({
    required this.authenticationService,
  }) : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final AuthenticationService authenticationService;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<EmailConfirmationState> emit) {
    final email = authenticationService.email;

    emit(EmailConfirmationShowingForm(email: email));
  }
}
