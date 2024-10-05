import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/deep_link_cubit.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_access_token.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_auth_code.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_login_token.dart';
import 'package:equatable/equatable.dart';

part 'connection_event.dart';
part 'connection_state.dart';

class ConnectionBloc extends Bloc<ConnectionEvent, ConnectionState> {
  ConnectionBloc({
    required this.deepLinkCubit,
    required this.retrieveLoginToken,
    required this.retrieveAuthCode,
    required this.retrieveAccessToken,
  }) : super(ConnectionInitial()) {
    on<SignupButtonPushed>(_onSignupButtonPushed);
    on<LoginButtonPushed>(_onLoginButtonPushed);
    on<Authenticated>(_onAuthenticated);
    deepLinkCubit.stream.listen((event) {
      if (event is AuthDeepLinkReceived) {
        _authenticate(event.code);
      }
    });
  }

  final RetrieveLoginToken retrieveLoginToken;
  final DeepLinkCubit deepLinkCubit;
  final RetrieveAuthCode retrieveAuthCode;
  final RetrieveAccessToken retrieveAccessToken;

  FutureOr<void> _onSignupButtonPushed(SignupButtonPushed event, Emitter<ConnectionState> emit) async {
    await retrieveAuthCode(NoParams());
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

  void _authenticate(String code) async {
    final result = await retrieveAccessToken(code);

    result.fold(
      (l) => null,
      (r) => add(Authenticated()),
    );
  }

  FutureOr<void> _onAuthenticated(Authenticated event, Emitter<ConnectionState> emit) {
    emit(Transitionning());
    emit(ConnectionInitial());
  }
}
