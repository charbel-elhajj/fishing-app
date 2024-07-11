part of 'email_login_bloc.dart';

class EmailLoginState extends Equatable {
  const EmailLoginState();

  @override
  List<Object> get props => [];
}

final class EmailLoginInitial extends EmailLoginState {}

class EmailLoginLoading extends EmailLoginState {}

class EmailLoginSuccess extends EmailLoginState {}

class EmailLoginFailure extends EmailLoginState {
  final String? error;

  const EmailLoginFailure({this.error});

  @override
  List<Object> get props => error != null ? [error!] : [''];
}
