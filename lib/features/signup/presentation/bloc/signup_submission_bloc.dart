import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/features/signup/domain/usecases/request_signup.dart';

part 'signup_submission_event.dart';
part 'signup_submission_state.dart';

class SignupSubmissionBloc extends Bloc<SignupSubmissionEvent, SignupSubmissionState> {
  SignupSubmissionBloc({
    required this.userCubit,
    required this.requestSignup,
  }) : super(SignupSubmissionLoading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final UserCubit userCubit;
  final RequestSignup requestSignup;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<SignupSubmissionState> emit) async {
    if (userCubit.state is UserSigningUp) {
      final request = (userCubit.state as UserSigningUp).user;
      emit(SignupSubmissionLoading());
      final result = await requestSignup(request);

      result.fold(
        (l) => emit(SignupSubmissionFailure()),
        (r) async {
          userCubit.signin(r);
          emit(SignupSubmissionSuccess());
        },
      );
    } else {
      emit(SignupSubmissionFailure());
    }
  }
}
