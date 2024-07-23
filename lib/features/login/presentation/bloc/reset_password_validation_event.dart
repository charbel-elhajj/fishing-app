part of 'reset_password_validation_bloc.dart';

sealed class ResetPasswordValidationEvent extends Equatable {
  const ResetPasswordValidationEvent();

  @override
  List<Object> get props => [];
}

class ResetPasswordValidationRequested extends ResetPasswordValidationEvent {
  final GlobalKey<FormState> formKey;
  final String password;
  final String passwordConfirmation;

  const ResetPasswordValidationRequested(
    this.formKey,
    this.password,
    this.passwordConfirmation,
  );

  @override
  List<Object> get props => [passwordConfirmation, password];
}

class PageLoaded extends ResetPasswordValidationEvent {
  final ResetPasswordConfirmationResponse response;

  const PageLoaded(this.response);

  @override
  List<Object> get props => [response];
}
