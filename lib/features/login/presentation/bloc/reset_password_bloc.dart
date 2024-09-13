import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_response.dart';
import 'package:click_and_fish/features/login/domain/usecases/request_reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  ResetPasswordBloc({required this.requestResetPassword}) : super(ResetPasswordInitial()) {
    on<ResetPasswordRequested>(_onResetPasswordRequested);
  }

  final RequestResetPassword requestResetPassword;

  FutureOr<void> _onResetPasswordRequested(ResetPasswordRequested event, Emitter<ResetPasswordState> emit) async {
    emit(ResetPasswordLoading());

    if (event.formKey.currentState!.validate()) {
      final response = await requestResetPassword(event.email);

      response.fold(
        (l) => emit(const ResetPasswordFailure(error: 'server')),
        (r) => emit(ResetPasswordSuccess(resetPasswordResponse: r)),
      );
    } else {
      emit(const ResetPasswordFailure());
    }
  }
}
