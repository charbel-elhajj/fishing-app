part of 'reset_password_confirmation_bloc.dart';

class ResetPasswordConfirmationState extends Equatable {
  const ResetPasswordConfirmationState();

  @override
  List<Object> get props => [];
}

class ResetPasswordConfirmationFillingForm extends ResetPasswordConfirmationState {
  ResetPasswordConfirmationFillingForm({
    required this.response,
    this.status = ResendCodeStatuses.waiting,
    this.secondsCount = 20,
  });

  final ResendCodeStatuses status;
  final int secondsCount;
  final ResetPasswordResponse response;

  ResetPasswordConfirmationFillingForm copyWith({int? secondsCount, ResendCodeStatuses? status}) {
    return ResetPasswordConfirmationFillingForm(
      response: this.response,
      status: status ?? this.status,
      secondsCount: secondsCount ?? this.secondsCount,
    );
  }

  @override
  List<Object> get props => [status, secondsCount];
}

class ResetPasswordConfirmationLoading extends ResetPasswordConfirmationState {}

class ResetPasswordConfirmationSuccess extends ResetPasswordConfirmationState {
  final ResetPasswordConfirmationResponse response;

  ResetPasswordConfirmationSuccess({required this.response});
}

class ResetPasswordConfirmationFailure extends ResetPasswordConfirmationFillingForm {
  final String? error;

  ResetPasswordConfirmationFailure({
    required super.response,
    super.status = ResendCodeStatuses.waiting,
    super.secondsCount = 20,
    this.error,
  });

  @override
  ResetPasswordConfirmationFailure copyWith({int? secondsCount, ResendCodeStatuses? status}) {
    return ResetPasswordConfirmationFailure(
      response: this.response,
      status: status ?? this.status,
      secondsCount: secondsCount ?? this.secondsCount,
      error: this.error,
    );
  }

  @override
  List<Object> get props => [error ?? '', status, secondsCount];
}

enum ResendCodeStatuses { resendable, waiting, blocked, error }
