import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';

part 'birth_date_event.dart';
part 'birth_date_state.dart';

class BirthDateBloc extends Bloc<BirthDateEvent, BirthDateState> {
  BirthDateBloc({required this.userCubit}) : super(BirthDateFillingForm()) {
    on<BirthDateChanged>(_onBirthDateChanged);
    on<BirthDateSubmitted>(_onBirthDateSubmitted);
  }

  final UserCubit userCubit;

  FutureOr<void> _onBirthDateChanged(BirthDateChanged event, Emitter<BirthDateState> emit) {
    final currentState = state as BirthDateFillingForm;
    emit(currentState.copyWith(birthDate: event.value));
  }

  FutureOr<void> _onBirthDateSubmitted(BirthDateSubmitted event, Emitter<BirthDateState> emit) {
    if (state is BirthDateFillingForm) {
      final birthDate = (state as BirthDateFillingForm).birthDate;
      if (birthDate != null) {
        if (userCubit.state is UserSigningUp) {
          final user = (userCubit.state as UserSigningUp).user;

          userCubit.updateUserRequest(user.copyWith(birthDate: birthDate));
          emit(BirthDateSuccess());
          emit(BirthDateFillingForm());
        } else {
          emit(BirthDateFailure(error: 'unknown'));
        }
      } else {
        emit(BirthDateFailure(error: 'mandatory'));
      }
    }
  }
}
