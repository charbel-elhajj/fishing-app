import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:flutter/material.dart';

part 'password_creation_event.dart';
part 'password_creation_state.dart';

class PasswordCreationBloc extends Bloc<PasswordCreationEvent, PasswordCreationState> {
  PasswordCreationBloc({
    required this.userCubit,
  }) : super(PasswordCreationFillingForm()) {
    on<PasswordCreationSubmitted>(_onPasswordCreationSubmitted);
  }

  final UserCubit userCubit;

  FutureOr<void> _onPasswordCreationSubmitted(
    PasswordCreationSubmitted event,
    Emitter<PasswordCreationState> emit,
  ) async {
    if (state is PasswordCreationFillingForm) {
      final isValid = event.formKey.currentState!.validate();
      if (isValid) {
        if (userCubit.state is UserSigningUp) {
          final user = (userCubit.state as UserSigningUp).user;

          userCubit.updateUserRequest(user.copyWith(password: event.password));
          emit(PasswordCreationSuccess());
          emit(PasswordCreationFillingForm());
        } else {
          emit(PasswordCreationFailure(error: 'unknown'));
        }
      } else {
        emit(PasswordCreationFailure());
      }
    }
  }
}
