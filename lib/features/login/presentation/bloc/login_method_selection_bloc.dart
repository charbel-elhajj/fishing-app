import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/features/login/domain/usecases/retrieve_token.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/deep_link_cubit.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

part 'login_method_selection_event.dart';
part 'login_method_selection_state.dart';

class LoginMethodSelectionBloc extends Bloc<LoginMethodSelectionEvent, LoginMethodSelectionState> {
  LoginMethodSelectionBloc({
    required this.authenticationService,
    required this.deepLinkCubit,
    required this.retrieveLoginToken,
    required this.userCubit,
  }) : super(
          LoginMethodSelectionSubmittingChoice(),
        ) {
    on<EmailLoginButtonPressed>(_onEmailLoginButtonPressed);
    on<TransitionStarted>(_onTransitionStarted);
  }

  final AuthenticationService authenticationService;
  final DeepLinkCubit deepLinkCubit;
  final RetrieveLoginToken retrieveLoginToken;
  final UserCubit userCubit;

  FutureOr<void> _onEmailLoginButtonPressed(
    EmailLoginButtonPressed event,
    Emitter<LoginMethodSelectionState> emit,
  ) async {
    final result = await retrieveLoginToken(NoParams());

    result.fold(
      (l) => null,
      (r) => emit(EmailSelectionValid()),
    );
  }

  FutureOr<void> _onTransitionStarted(
    TransitionStarted event,
    Emitter<LoginMethodSelectionState> emit,
  ) {
    if (state is EmailSelectionValid) {
      emit(LoginMethodSelectionSubmittingChoice());
    }
  }
}
