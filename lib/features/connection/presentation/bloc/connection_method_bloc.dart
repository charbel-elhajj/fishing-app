import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_login_token.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_signup_token.dart';
import 'package:click_and_fish/features/connection/domain/usecases/signin_with_facebook.dart';
import 'package:click_and_fish/features/connection/domain/usecases/signin_with_google.dart';
import 'package:equatable/equatable.dart';

part 'connection_method_event.dart';
part 'connection_method_state.dart';

class ConnectionMethodBloc extends Bloc<ConnectionMethodEvent, ConnectionMethodState> {
  ConnectionMethodBloc({
    required this.retrieveLoginToken,
    required this.retrieveSignupToken,
    required this.signinWithGoogle,
    required this.signinWithFacebook,
  }) : super(ConnectionLoading()) {
    on<PageLoaded>(_onPageLoaded);
    on<EmailButtonPushed>(_onEmailButtonPushed);
    on<GoogleButtonPushed>(_onGoogleButtonPushed);
    on<FacebookButtonPushed>(_onFacebookButtonPushed);
  }

  final RetrieveLoginToken retrieveLoginToken;
  final RetrieveSignupToken retrieveSignupToken;
  final SigninWithGoogle signinWithGoogle;
  final SigninWithFacebook signinWithFacebook;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<ConnectionMethodState> emit) {
    emit(ConnectionMethodInitial(action: event.action));
  }

  FutureOr<void> _onEmailButtonPushed(EmailButtonPushed event, Emitter<ConnectionMethodState> emit) async {
    if (state is ConnectionMethodInitial) {
      final currentState = state as ConnectionMethodInitial;
      final useCase = currentState.action == 'signup' ? retrieveSignupToken : retrieveLoginToken;
      await _signIn(emit, currentState, useCase);
    }
  }

  FutureOr<void> _onGoogleButtonPushed(GoogleButtonPushed event, Emitter<ConnectionMethodState> emit) async {
    final currentState = state;
    await _signIn(emit, currentState, signinWithGoogle);
  }

  FutureOr<void> _onFacebookButtonPushed(FacebookButtonPushed event, Emitter<ConnectionMethodState> emit) async {
    final currentState = state;
    await _signIn(emit, currentState, signinWithFacebook);
  }

  Future<void> _signIn(
    Emitter<ConnectionMethodState> emit,
    ConnectionMethodState currentState,
    UseCase usecCase,
  ) async {
    emit(ConnectionLoading());
    final result = await usecCase(NoParams());

    result.fold(
      (l) => emit(currentState),
      (r) => emit(Transitionning()),
    );
  }
}
