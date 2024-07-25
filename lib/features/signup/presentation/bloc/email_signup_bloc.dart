import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:fish_mate/features/signup/domain/usecases/check_email_exists.dart';
import 'package:flutter/material.dart';

part 'email_signup_event.dart';
part 'email_signup_state.dart';

class EmailSignupBloc extends Bloc<EmailSignupEvent, EmailSignupState> {
  EmailSignupBloc({
    required this.checkEmailExists,
    required this.userCubit,
  }) : super(EmailSignupFillingForm(newsletterChecked: false)) {
    on<NewsletterToggled>(_onNewsletterToggled);
    on<EmailSignupSubmitted>(_onEmailSignupSubmitted);
  }

  final CheckEmailExists checkEmailExists;
  final UserCubit userCubit;

  FutureOr<void> _onNewsletterToggled(NewsletterToggled event, Emitter<EmailSignupState> emit) {
    final currentState = state as EmailSignupFillingForm;
    emit(currentState.copyWith(newsletterChecked: event.value));
  }

  FutureOr<void> _onEmailSignupSubmitted(EmailSignupSubmitted event, Emitter<EmailSignupState> emit) async {
    if (state is EmailSignupFillingForm) {
      final isValid = event.formKey.currentState!.validate();
      final isChecked = (state as EmailSignupFillingForm).newsletterChecked;

      if (isValid) {
        emit(EmailSignupLoading());
        final result = await checkEmailExists(event.email);
        result.fold(
          (l) => emit(EmailSignupFailure(
            newsletterChecked: false,
            error: 'unknown',
          )),
          (r) => r
              ? _saveForm(emit, email: event.email, isChecked: isChecked)
              : emit(EmailSignupFailure(
                  newsletterChecked: false,
                  error: 'already_exists',
                )),
        );
      } else {
        emit(EmailSignupFailure(newsletterChecked: isChecked));
      }
    }
  }

  _saveForm(Emitter<EmailSignupState> emit, {required String email, required bool isChecked}) {
    if (userCubit.state is UserSigningUp) {
      final user = (userCubit.state as UserSigningUp).user;

      userCubit.updateUserRequest(user.copyWith(email: email, hasSubscribedToNewsLetter: isChecked));
      emit(EmailSignupSuccess(newsletterChecked: false));
    } else {
      emit(EmailSignupFailure(newsletterChecked: false, error: 'unknown'));
    }
  }
}
