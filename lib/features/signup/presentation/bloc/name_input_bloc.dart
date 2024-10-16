import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/entities/user_request.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:flutter/material.dart';

part 'name_input_event.dart';
part 'name_input_state.dart';

class NameInputBloc extends Bloc<NameInputEvent, NameInputState> {
  NameInputBloc({
    required this.userCubit,
    required this.settingsCubit,
  }) : super(NameInputFillingForm()) {
    on<NameInputSubmitted>(_onNameInputSubmitted);
  }

  final UserCubit userCubit;
  final SettingsCubit settingsCubit;

  FutureOr<void> _onNameInputSubmitted(
    NameInputSubmitted event,
    Emitter<NameInputState> emit,
  ) async {
    if (state is NameInputFillingForm) {
      final isValid = event.formKey.currentState!.validate();
      if (isValid) {
        if (userCubit.state is UserSigningUp) {
          final user = (userCubit.state as UserSigningUp).user;

          userCubit.updateUserRequest(
            user.copyWith(
              firstName: event.firstName,
              lastName: event.lastName,
              country: settingsCubit.state.country,
              language: settingsCubit.state.language,
            ),
          );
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

  UserRequest? get _userRequest => (userCubit.state is UserSigningUp) ? (userCubit.state as UserSigningUp).user : null;

  String get initialFirstName => _userRequest?.firstName ?? '';
  String get initialLastName => _userRequest?.lastName ?? '';
}
