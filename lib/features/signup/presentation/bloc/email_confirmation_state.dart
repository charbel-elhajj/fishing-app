part of 'email_confirmation_bloc.dart';

class EmailConfirmationState extends Equatable {
  const EmailConfirmationState();

  @override
  List<Object> get props => [];
}

class EmailConfirmationFillingForm extends EmailConfirmationState {
  EmailConfirmationFillingForm({
    required this.email,
  });
  final String email;

  @override
  List<Object> get props => [email];
}

class EmailConfirmationLoading extends EmailConfirmationState {}

class EmailConfirmationSuccess extends EmailConfirmationFillingForm {
  EmailConfirmationSuccess({required super.email});
}

class EmailConfirmationFailure extends EmailConfirmationFillingForm {
  final String? error;

  EmailConfirmationFailure({
    required super.email,
    this.error,
  });

  @override
  List<Object> get props => [error ?? '', email];
}
