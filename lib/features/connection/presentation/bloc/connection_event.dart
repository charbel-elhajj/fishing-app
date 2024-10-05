part of 'connection_bloc.dart';

class ConnectionEvent extends Equatable {
  const ConnectionEvent();

  @override
  List<Object> get props => [];
}

class SignupButtonPushed extends ConnectionEvent {}

class LoginButtonPushed extends ConnectionEvent {}

class Authenticated extends ConnectionEvent {}
