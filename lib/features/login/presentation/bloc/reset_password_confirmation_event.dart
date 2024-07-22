part of 'reset_password_confirmation_bloc.dart';

class ResetPasswordConfirmationEvent extends Equatable {
  const ResetPasswordConfirmationEvent();

  @override
  List<Object> get props => [];
}

class ResetPasswordConfirmationSent extends ResetPasswordConfirmationEvent {
  final GlobalKey<FormState> formKey;
  final String code;

  const ResetPasswordConfirmationSent(
    this.formKey,
    this.code,
  );

  @override
  List<Object> get props => [code];
}

class PageLoaded extends ResetPasswordConfirmationEvent {
  final ResetPasswordResponse response;

  const PageLoaded(this.response);

  @override
  List<Object> get props => [response];
}

class TickerTicked extends ResetPasswordConfirmationEvent {}

class CodeResendRequested extends ResetPasswordConfirmationEvent {}
