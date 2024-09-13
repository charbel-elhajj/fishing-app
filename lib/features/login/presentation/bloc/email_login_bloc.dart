import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:click_and_fish/features/login/domain/entities/email_login_request.dart';
import 'package:click_and_fish/features/login/domain/usecases/request_email_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'email_login_event.dart';
part 'email_login_state.dart';

class EmailLoginBloc extends Bloc<EmailLoginEvent, EmailLoginState> {
  EmailLoginBloc({required this.requestEmailLogin}) : super(EmailLoginInitial()) {
    on<EmailLoginRequested>(_onEmailLoginRequested);
  }

  final RequestEmailLogin requestEmailLogin;

  FutureOr<void> _onEmailLoginRequested(EmailLoginRequested event, Emitter<EmailLoginState> emit) async {
    emit(EmailLoginLoading());

    if (event.formKey.currentState!.validate()) {
      final request = EmailLoginRequest(email: event.email, password: event.password);
      final response = await requestEmailLogin(request);

      response.fold(
        (l) => emit(const EmailLoginFailure(error: 'authentication')),
        (r) => emit(EmailLoginSuccess()),
      );
    } else {
      emit(const EmailLoginFailure());
    }
  }
}
