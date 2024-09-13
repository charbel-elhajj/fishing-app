import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/features/signup/domain/entities/phone_confirmation_request.dart';
import 'package:click_and_fish/features/signup/domain/usecases/send_phone_confirmation.dart';
import 'package:flutter/material.dart';

part 'phone_confirmation_event.dart';
part 'phone_confirmation_state.dart';

class PhoneConfirmationBloc extends Bloc<PhoneConfirmationEvent, PhoneConfirmationState> {
  PhoneConfirmationBloc({
    required this.sendEamilConfirmation,
  }) : super(PhoneConfirmationLoading()) {
    on<PhoneConfirmationSent>(_onPhoneConfirmationSent);
    on<PageLoaded>(_onPageLoaded);
  }

  final SendPhoneConfirmation sendEamilConfirmation;

  FutureOr<void> _onPhoneConfirmationSent(
    PhoneConfirmationSent event,
    Emitter<PhoneConfirmationState> emit,
  ) async {
    if (state is PhoneConfirmationFillingForm) {
      final currentState = state as PhoneConfirmationFillingForm;
      final phone = currentState.phone;

      emit(PhoneConfirmationLoading());

      if (event.formKey.currentState!.validate()) {
        final response = await sendEamilConfirmation(PhoneConfirmationRequest(
          phone: phone,
          code: event.code,
        ));

        response.fold(
          (l) => emit(PhoneConfirmationFailure(
            phone: phone,
            error: 'server',
          )),
          (r) => r
              ? emit(PhoneConfirmationSuccess(phone: phone))
              : emit(PhoneConfirmationFailure(phone: phone, error: 'incorrect')),
        );
      } else {
        emit(PhoneConfirmationFailure(phone: phone));
      }
    }
  }

  FutureOr<void> _onPageLoaded(
    PageLoaded event,
    Emitter<PhoneConfirmationState> emit,
  ) {
    emit(PhoneConfirmationFillingForm(phone: event.phone));
  }
}
