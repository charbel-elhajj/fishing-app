import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/features/signup/domain/usecases/check_phone_exists.dart';
import 'package:flutter/material.dart';

part 'phone_number_event.dart';
part 'phone_number_state.dart';

class PhoneNumberBloc extends Bloc<PhoneNumberEvent, PhoneNumberState> {
  PhoneNumberBloc({
    required this.checkPhoneExists,
    required this.userCubit,
  }) : super(PhoneNumberFillingForm(
          dialCode: defaultDialCode,
          countryCode: defaultCountryCode,
        )) {
    on<FormSubmitted>(_onFormSubmitted);
    on<CountryCodeChanged>(_onCountryCodeChanged);
  }

  final CheckPhoneExists checkPhoneExists;
  final UserCubit userCubit;

  FutureOr<void> _onFormSubmitted(FormSubmitted event, Emitter<PhoneNumberState> emit) async {
    if (state is PhoneNumberFillingForm) {
      final isValid = event.formKey.currentState!.validate() && event.phone.isNotEmpty;
      final dialCode = (state as PhoneNumberFillingForm).dialCode;
      final countryCode = (state as PhoneNumberFillingForm).countryCode;

      if (isValid) {
        emit(PhoneNumberLoading());
        final phoneNumber = '+$dialCode${event.phone}';
        final result = await checkPhoneExists(phoneNumber);
        result.fold(
          (l) => emit(PhoneNumberFailure(
            dialCode: dialCode,
            countryCode: countryCode,
            error: 'unknown',
          )),
          (r) => r
              ? _saveForm(
                  emit,
                  phone: event.phone,
                  dialCode: dialCode,
                  countryCode: countryCode,
                )
              : emit(PhoneNumberFailure(
                  dialCode: dialCode,
                  countryCode: countryCode,
                  error: 'already_exists',
                )),
        );
      } else {
        emit(PhoneNumberFailure(dialCode: dialCode, countryCode: countryCode, error: 'required_field'));
      }
    }
  }

  FutureOr<void> _onCountryCodeChanged(CountryCodeChanged event, Emitter<PhoneNumberState> emit) {
    if (state is PhoneNumberFillingForm) {
      final currentState = state as PhoneNumberFillingForm;
      emit(currentState.copyWith(dialCode: event.dialCode, countryCode: event.countryCode));
    }
  }

  _saveForm(
    Emitter<PhoneNumberState> emit, {
    required String phone,
    required String dialCode,
    required String countryCode,
  }) {
    if (userCubit.state is UserSigningUp) {
      final user = (userCubit.state as UserSigningUp).user;

      userCubit.updateUserRequest(user.copyWith(phone: phone, dialCode: dialCode));
      emit(PhoneNumberSuccess(dialCode: dialCode, countryCode: countryCode));
    } else {
      emit(PhoneNumberFailure(dialCode: dialCode, countryCode: countryCode, error: 'unknown'));
    }
    emit(PhoneNumberSuccess(dialCode: dialCode, countryCode: countryCode));
  }
}
