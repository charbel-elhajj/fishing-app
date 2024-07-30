import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:flutter/material.dart';

part 'name_input_event.dart';
part 'name_input_state.dart';

class NameInputBloc extends Bloc<NameInputEvent, NameInputState> {
  NameInputBloc({required this.userCubit}) : super(NameInputFillingForm()) {
    on<NameInputSubmitted>(_onNameInputSubmitted);
  }

  final UserCubit userCubit;

  FutureOr<void> _onNameInputSubmitted(
    NameInputSubmitted event,
    Emitter<NameInputState> emit,
  ) async {
    if (state is NameInputFillingForm) {
      final isValid = event.formKey.currentState!.validate();
      if (isValid) {
        if (userCubit.state is UserSigningUp) {
          final user = (userCubit.state as UserSigningUp).user;

          userCubit.updateUserRequest(user.copyWith(firstName: event.firstName, lastName: event.lastName));
          emit(NameInputSuccess());
          emit(NameInputFillingForm());
        } else {
          emit(NameInputFailure(error: 'unknown'));
        }
      } else {
        emit(NameInputFailure());
      }
    }
  }
}
