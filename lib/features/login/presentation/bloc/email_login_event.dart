part of 'email_login_bloc.dart';

class EmailLoginEvent extends Equatable {
  const EmailLoginEvent();

  @override
  List<Object> get props => [];
}

class EmailLoginRequested extends EmailLoginEvent {
  final GlobalKey<FormState> formKey;
  final String email;
  final String password;

  const EmailLoginRequested(
    this.formKey,
    this.email,
    this.password,
  );

  @override
  List<Object> get props => [email, password];
}
