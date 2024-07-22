part of 'reset_password_validation_bloc.dart';

class ResetPasswordValidationState extends Equatable {
  const ResetPasswordValidationState();

  @override
  List<Object> get props => [];
}

final class ResetPasswordValidationInitial extends ResetPasswordValidationState {}

class ResetPasswordValidationLoading extends ResetPasswordValidationState {}

class ResetPasswordValidationSuccess extends ResetPasswordValidationState {}

class ResetPasswordValidationFailure extends ResetPasswordValidationState {
  final String? error;

  const ResetPasswordValidationFailure({this.error});

  @override
  List<Object> get props => error != null ? [error!] : [''];
}
