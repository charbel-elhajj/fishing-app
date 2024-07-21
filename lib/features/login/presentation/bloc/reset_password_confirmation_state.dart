part of 'reset_password_confirmation_bloc.dart';

class ResetPasswordConfirmationState extends Equatable {
  const ResetPasswordConfirmationState();

  @override
  List<Object> get props => [];
}

class ResetPasswordConfirmationFillingForm extends ResetPasswordConfirmationState {
  ResetPasswordConfirmationFillingForm({required this.response});

  final ResetPasswordResponse response;
}

class ResetPasswordConfirmationLoading extends ResetPasswordConfirmationState {}

class ResetPasswordConfirmationSuccess extends ResetPasswordConfirmationState {}

class ResetPasswordConfirmationFailure extends ResetPasswordConfirmationFillingForm {
  final String? error;
  final ResetPasswordResponse response;

  ResetPasswordConfirmationFailure({
    required this.response,
    this.error,
  }) : super(response: response);

  @override
  List<Object> get props => error != null ? [error!] : [''];
}
