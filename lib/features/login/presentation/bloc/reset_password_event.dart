part of 'reset_password_bloc.dart';

class ResetPasswordEvent extends Equatable {
  const ResetPasswordEvent();

  @override
  List<Object> get props => [];
}

class ResetPasswordRequested extends ResetPasswordEvent {
  final GlobalKey<FormState> formKey;
  final String email;

  const ResetPasswordRequested(
    this.formKey,
    this.email,
  );

  @override
  List<Object> get props => [email];
}
