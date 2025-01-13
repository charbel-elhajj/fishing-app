import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/signup/domain/entities/phone.dart';
import 'package:click_and_fish/features/signup/domain/usecases/send_confirmation_sms.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/features/signup/domain/entities/phone_confirmation_request.dart';
import 'package:click_and_fish/features/signup/domain/usecases/send_phone_confirmation.dart';
import 'package:flutter/material.dart';

part 'phone_confirmation_event.dart';
part 'phone_confirmation_state.dart';

class PhoneConfirmationBloc extends Bloc<PhoneConfirmationEvent, PhoneConfirmationState> {
  PhoneConfirmationBloc({
    required this.sendPhoneConfirmation,
    required this.sendConfirmationSms,
  }) : super(PhoneConfirmationLoading()) {
    on<PhoneConfirmationSent>(_onPhoneConfirmationSent);
    on<PageLoaded>(_onPageLoaded);
    on<ResendLinkPushed>(_onResendLinkPushed);
  }

  final SendPhoneConfirmation sendPhoneConfirmation;
  final SendConfirmationSms sendConfirmationSms;

  FutureOr<void> _onPhoneConfirmationSent(
    PhoneConfirmationSent event,
    Emitter<PhoneConfirmationState> emit,
  ) async {
    if (state is PhoneConfirmationFillingForm) {
      final currentState = state as PhoneConfirmationFillingForm;
      final phone = currentState.phone;
      final dialCode = currentState.dialCode;

      emit(PhoneConfirmationLoading());

      if (event.formKey.currentState!.validate()) {
        final response = await sendPhoneConfirmation(PhoneConfirmationRequest(
          dialCode: dialCode,
          phone: phone,
          code: event.code,
        ));

        response.fold(
          (l) => emit(PhoneConfirmationFailure(
            dialCode: dialCode,
            phone: phone,
            error: 'incorrect',
            canSendSms: currentState.canSendSms,
          )),
          (r) => emit(PhoneConfirmationSuccess(dialCode: dialCode, phone: phone)),
        );
      } else {
        emit(PhoneConfirmationFailure(
          dialCode: dialCode,
          phone: phone,
          canSendSms: currentState.canSendSms,
        ));
      }
    }
  }

  FutureOr<void> _onPageLoaded(
    PageLoaded event,
    Emitter<PhoneConfirmationState> emit,
  ) {
    emit(PhoneConfirmationFillingForm(phone: event.phone, dialCode: event.dialCode));
  }

  FutureOr<void> _onResendLinkPushed(ResendLinkPushed event, Emitter<PhoneConfirmationState> emit) async {
    if (state is PhoneConfirmationFillingForm) {
      final currentState = state as PhoneConfirmationFillingForm;
      if (currentState.canSendSms) {
        emit(PhoneConfirmationLoading());

        final result = await sendConfirmationSms(Phone(
          dialCode: currentState.dialCode,
          phone: currentState.phone,
        ));

        result.fold(
          (l) => emit(currentState.copyWith(canSendSms: false, smsError: true)),
          (r) => emit(currentState.copyWith(canSendSms: false)),
        );
      }
    }
  }
}
