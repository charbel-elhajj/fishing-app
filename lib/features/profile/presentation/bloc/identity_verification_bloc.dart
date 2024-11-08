import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'identity_verification_event.dart';
part 'identity_verification_state.dart';

class IdentityVerificationBloc extends Bloc<IdentityVerificationEvent, IdentityVerificationState> {
  IdentityVerificationBloc({
    required this.userCubit,
  }) : super(IdentityVerificationInitial()) {
    on<SubmitButtonPressed>(_onSubmitButtonPressed);
  }

  final UserCubit userCubit;

  FutureOr<void> _onSubmitButtonPressed(SubmitButtonPressed event, Emitter<IdentityVerificationState> emit) {
    if (state is IdentityVerificationInitial) {
      final isValid = event.formKey.currentState!.validate();
      if (isValid) {
        final firstName = event.firstName;
        final lastName = event.lastName;
        final fullName = '$firstName $lastName';
        emit(SubmittingForm(fullName: fullName));
        emit(IdentityVerificationInitial());
      }
    }
  }

  UserDetails get _userDetails => ((userCubit.state) as UserLoggedIn).userDetails;

  String get initialFirstName => _userDetails.firstName;
  String get initialLastName => _userDetails.lastName;
}
