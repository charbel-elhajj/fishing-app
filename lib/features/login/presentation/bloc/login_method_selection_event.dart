part of 'login_method_selection_bloc.dart';

class LoginMethodSelectionEvent extends Equatable {
  const LoginMethodSelectionEvent();

  @override
  List<Object> get props => [];
}

class EmailLoginButtonPressed extends LoginMethodSelectionEvent {}

class TransitionStarted extends LoginMethodSelectionEvent {}
