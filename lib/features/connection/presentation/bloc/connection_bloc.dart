import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_signup_token.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_login_token.dart';
import 'package:equatable/equatable.dart';

part 'connection_event.dart';
part 'connection_state.dart';

class ConnectionBloc extends Bloc<ConnectionEvent, ConnectionState> {
  ConnectionBloc({
    required this.retrieveLoginToken,
    required this.retrieveSignupToken,
  }) : super(ConnectionInitial()) {
    on<SignupButtonPushed>(_onSignupButtonPushed);
    on<LoginButtonPushed>(_onLoginButtonPushed);
    on<Authenticated>(_onAuthenticated);
  }

  final RetrieveLoginToken retrieveLoginToken;
  final RetrieveSignupToken retrieveSignupToken;

  FutureOr<void> _onSignupButtonPushed(SignupButtonPushed event, Emitter<ConnectionState> emit) async {
    final result = await retrieveSignupToken(NoParams());

    result.fold(
      (l) => null,
      (r) {
        emit(Transitionning());
        emit(ConnectionInitial());
      },
    );
  }

  FutureOr<void> _onLoginButtonPushed(LoginButtonPushed event, Emitter<ConnectionState> emit) async {
    final result = await retrieveLoginToken(NoParams());

    result.fold(
      (l) => null,
      (r) {
        emit(Transitionning());
        emit(ConnectionInitial());
      },
    );
  }

  FutureOr<void> _onAuthenticated(Authenticated event, Emitter<ConnectionState> emit) {
    emit(Transitionning());
    emit(ConnectionInitial());
  }
}
