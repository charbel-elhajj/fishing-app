part of 'reset_password_validation_bloc.dart';

class ResetPasswordValidationState extends Equatable {
  const ResetPasswordValidationState();

  @override
  List<Object> get props => [];
}

class ResetPasswordValidationFillingForm extends ResetPasswordValidationState {
  final ResetPasswordConfirmationResponse response;

  ResetPasswordValidationFillingForm({required this.response});
}

class ResetPasswordValidationLoading extends ResetPasswordValidationState {}

class ResetPasswordValidationSuccess extends ResetPasswordValidationState {}

class ResetPasswordValidationFailure extends ResetPasswordValidationFillingForm {
  final String? error;

  ResetPasswordValidationFailure({required super.response, this.error});

  @override
  List<Object> get props => error != null ? [error!] : [''];
}
