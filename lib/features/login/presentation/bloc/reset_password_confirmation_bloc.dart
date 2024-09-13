import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_confirmation_request.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_confirmation_response.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_response.dart';
import 'package:click_and_fish/features/login/domain/usecases/request_reset_password.dart';
import 'package:click_and_fish/features/login/domain/usecases/send_reset_password_confirmation.dart';
import 'package:flutter/material.dart';

part 'reset_password_confirmation_event.dart';
part 'reset_password_confirmation_state.dart';

class ResetPasswordConfirmationBloc extends Bloc<ResetPasswordConfirmationEvent, ResetPasswordConfirmationState> {
  ResetPasswordConfirmationBloc({
    required this.sendResetPasswordConfirmation,
    required this.requestResetPassword,
  }) : super(ResetPasswordConfirmationLoading()) {
    on<ResetPasswordConfirmationSent>(_onResetPasswordConfirmationSent);
    on<PageLoaded>(_onPageLoaded);
    on<TickerTicked>(_onTickerTicked);
    on<CodeResendRequested>(_onCodeResendRequested);
  }

  final SendResetPasswordConfirmation sendResetPasswordConfirmation;
  final RequestResetPassword requestResetPassword;
  Timer? _ticker;

  void _startTicker() {
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      add(TickerTicked());
    });
  }

  void _stopTicker() => _ticker?.cancel();

  @override
  Future<void> close() {
    _ticker?.cancel();
    return super.close();
  }

  FutureOr<void> _onResetPasswordConfirmationSent(
    ResetPasswordConfirmationSent event,
    Emitter<ResetPasswordConfirmationState> emit,
  ) async {
    if (state is ResetPasswordConfirmationFillingForm) {
      final currentState = state as ResetPasswordConfirmationFillingForm;
      final confirmationData = currentState.response;
      final secondsCount = currentState.secondsCount;
      final status = currentState.status;

      emit(ResetPasswordConfirmationLoading());

      if (event.formKey.currentState!.validate()) {
        final response = await sendResetPasswordConfirmation(ResetPasswordConfirmationRequest(
          email: confirmationData.email,
          token: confirmationData.token,
          code: event.code,
        ));

        response.fold(
          (l) => emit(ResetPasswordConfirmationFailure(
            response: confirmationData,
            error: 'server',
            secondsCount: secondsCount,
            status: status,
          )),
          (r) => emit(ResetPasswordConfirmationSuccess(response: r)),
        );
      } else {
        emit(ResetPasswordConfirmationFailure(
          response: confirmationData,
          secondsCount: secondsCount,
          status: status,
        ));
      }
    }
  }

  FutureOr<void> _onPageLoaded(
    PageLoaded event,
    Emitter<ResetPasswordConfirmationState> emit,
  ) {
    emit(ResetPasswordConfirmationFillingForm(response: event.response));
    _startTicker();
  }

  FutureOr<void> _onTickerTicked(TickerTicked event, Emitter<ResetPasswordConfirmationState> emit) async {
    if (state is ResetPasswordConfirmationFillingForm) {
      final currentState = state as ResetPasswordConfirmationFillingForm;
      if (currentState.status != ResendCodeStatuses.waiting) {
        return;
      }

      final secondsCount = currentState.secondsCount;

      if (secondsCount > 0) {
        emit(currentState.copyWith(secondsCount: secondsCount - 1));
      } else {
        _stopTicker();
        emit(currentState.copyWith(status: ResendCodeStatuses.resendable));
      }
    }
  }

  FutureOr<void> _onCodeResendRequested(CodeResendRequested event, Emitter<ResetPasswordConfirmationState> emit) async {
    if (state is ResetPasswordConfirmationFillingForm) {
      final currentState = state as ResetPasswordConfirmationFillingForm;
      if (currentState.status != ResendCodeStatuses.resendable) {
        return;
      }

      emit(ResetPasswordConfirmationLoading());
      final response = await requestResetPassword(currentState.response.email);
      response.fold(
        (l) => emit(ResetPasswordConfirmationFillingForm(
          response: currentState.response,
          status: ResendCodeStatuses.error,
        )),
        (r) => emit(ResetPasswordConfirmationFillingForm(
          response: r,
          status: ResendCodeStatuses.blocked,
        )),
      );
    }
  }
}
